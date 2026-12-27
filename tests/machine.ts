// Bare 8080 with the monitor calls trapped: scripted keys, a tape kept in an
// array, the display controller always ready.
import { readFileSync } from "node:fs";
import { join } from "node:path";
import type { Program } from "./build";
import { I8080 } from "./rk86/i8080.ts";

const MONITOR = join(import.meta.dir, "rk86/mon32.bin");
const WIDTH = 78;
const SCREEN = 0x6000;

export const KEY = {
  left: 0x08, right: 0x18, up: 0x19, down: 0x1a,
  fire: 0x20, z: 0x5a, x: 0x58,
};
const NONE = 0xff;

export class Machine {
  memory = new Uint8Array(0x10000);
  tape: number[] = [];
  tapePosition = 0;
  cpu: I8080;
  /** the program has gone back to the monitor */
  exited = false;
  /** one entry a keyboard poll; after them the held key */
  private keys: number[] = [];
  held = NONE;
  /** messages shown so far */
  messages: string[] = [];
  private loop: number;
  private wait: number;
  private message: number;
  private death: number;
  private tapeIn: number;
  private tapeOut: number;

  constructor(readonly program: Program) {
    const memory = this.memory;
    this.loop = program.address("main_loop");
    this.wait = program.address("wait_press");
    this.death = program.address("death");
    this.message = program.address("show_message");
    memory.set(program.memory.subarray(0, 0x7600));
    memory.set(readFileSync(MONITOR).subarray(0, 2048), 0xf800);
    // block routines of the monitor call these two past the jump table
    this.tapeIn = memory[0xf807] | (memory[0xf808] << 8);
    this.tapeOut = memory[0xf80d] | (memory[0xf80e] << 8);
    this.cpu = new I8080({
      memory: {
        read: (at: number) => ((at &= 0xffff) === 0xc001 ? 0x20 : memory[at]),
        write: (at: number, value: number) => {
          if ((at &= 0xffff) < 0x8000) memory[at] = value;
        },
      },
      io: { input: () => 0xff, output: () => {}, interrupt: () => {} },
    } as unknown as ConstructorParameters<typeof I8080>[0]);
    this.cpu.sp = 0x76cf;
    this.cpu.jump(0);
    this.frames(2);
  }

  at(label: string): number {
    return this.memory[this.program.address(label)];
  }

  word(label: string): number {
    const at = this.program.address(label);
    return this.memory[at] | (this.memory[at + 1] << 8);
  }

  set(label: string, ...bytes: number[]) {
    this.memory.set(bytes, this.program.address(label));
  }

  /** The flag of an object: 0 lies, 80h carried, 7Fh gone. */
  flag(object: string): number {
    return this.memory[this.program.address(object) + 0x1f];
  }

  /** The number of the current room. */
  get room(): number {
    return this.memory[this.word("room")];
  }

  private step() {
    const { cpu } = this;
    switch (cpu.pc) {
      case 0xf800:
        this.exited = true;
        return;
      case 0xf81b:
        cpu.set_a(this.keys.length ? this.keys.shift()! : this.held);
        break;
      case this.tapeOut:
        this.tape.push(cpu.c());
        break;
      case this.tapeIn:
        cpu.set_a(this.readTape(cpu.a() === 0xff));
        break;
      case 0xf809:
      case 0xf82d:
        break;
      default:
        // the tape and checksum routines of the monitor run as they are
        cpu.instruction();
        return;
    }
    cpu.pc = cpu.ret();
  }

  private readTape(sync: boolean): number {
    if (sync)
      while (this.tape[this.tapePosition++] !== 0xe6)
        if (this.tapePosition > this.tape.length) throw new Error("no sync");
    return this.tape[this.tapePosition++] ?? 0;
  }

  /** Runs until the main loop has begun `count` more times. */
  frames(count: number) {
    while (count-- > 0 && !this.exited)
      this.run(() => this.cpu.pc === this.loop);
  }

  private run(done: () => boolean, limit = 3e7) {
    for (let i = 0; i < limit; i++) {
      // a message waits: note it is read and go on
      if (this.cpu.pc === this.wait && !this.keys.length)
        this.keys.push(KEY.fire);
      // after a death the program wants fire: once in the pause, once more
      if (this.cpu.pc === this.death && !this.keys.length)
        this.keys.push(KEY.fire, KEY.fire);
      if (this.cpu.pc === this.message) this.messages.push(this.text());
      this.step();
      if (this.exited || done()) return;
    }
    throw new Error(`stuck at ${this.cpu.pc.toString(16)}`);
  }

  /** The message at DE on one line. */
  private text(): string {
    let text = "";
    const start = this.cpu.de();
    for (let at = start; this.memory[at] !== 0xfe; at++) {
      if (this.memory[at] === 9) at++;
      else text += letter(this.memory[at]);
    }
    return text.trim().replace(/ +/g, " ");
  }

  /** Keys for the bag and the menu: each is seen once, then let go. */
  press(...keys: number[]) {
    for (const key of keys) this.keys.push(key, NONE);
    this.run(() => !this.keys.length);
  }

  /**
   * Plays a recording (tests/playthrough.keys) from here to its last key or to
   * the exit, calling `watch` whenever the main loop begins. Returns the number
   * of keys left.
   */
  play(recording: string, watch: () => void = () => {}): number {
    const codes: Record<string, number> = {
      L: KEY.left, R: KEY.right, U: KEY.up, Z: KEY.z, X: KEY.x, F: KEY.fire,
      ".": NONE,
    };
    for (const line of recording.split("\n"))
      if (!line.startsWith(";"))
        for (const [, key, count] of line.matchAll(/(\S)(\d+)/g))
          for (let i = 0; i < +count; i++) this.keys.push(codes[key]);
    while (this.keys.length && !this.exited) {
      this.run(() => this.cpu.pc === this.loop || !this.keys.length);
      if (this.cpu.pc === this.loop) watch();
    }
    if (!this.exited) this.run(() => false);
    return this.keys.length;
  }

  hold(key: number, frames: number) {
    this.held = key;
    this.frames(frames);
    this.held = NONE;
  }

  /** Puts Dizzy somewhere and lets him land. */
  go(room: number, x: number, y: number) {
    const at = this.program.address(`room_${room}`);
    const cell = SCREEN + (33 - y) * WIDTH + x + 7;
    this.set("room", at & 255, at >> 8);
    this.set("dizzy_y", y, x);
    this.set("dizzy_cell", cell & 255, cell >> 8);
    this.set("mode", 0);
    this.cpu.sp = 0x76cf;
    this.cpu.jump(this.program.address("enter_room"));
    this.frames(2);
    for (let i = 0; this.at("mode") === 7 && i < 1000; i++) this.frames(1);
  }

  /** Puts an object into the empty bag. */
  carry(object: string) {
    this.memory[this.program.address(object) + 0x1f] = 0x80;
    this.set("bag_count", 1);
  }

  /** Hands the object over; returns the messages that follow. */
  give(object: string): string[] {
    this.carry(object);
    this.messages = [];
    this.press(KEY.fire);
    // somebody may talk first
    const bag = this.program.address("bag_loop");
    this.run(() => this.cpu.pc === bag);
    this.press(KEY.left, KEY.fire);
    if (!this.exited) this.frames(1);
    return this.messages;
  }

  row(line: number, column = 8, length = 62): string {
    const at = SCREEN + line * WIDTH + column;
    return [...this.memory.subarray(at, at + length)]
      .map((code) => letter(code))
      .join("");
  }

  screen(): string {
    return Array.from({ length: 33 }, (_, i) => this.row(i).trimEnd()).join("\n");
  }
}

const BLOCKS = " ▘▝▀▗▚▐▜        ▖▌▞▛▄▙▟█    │─ ⌐ ";
const RUSSIAN = "ЮАБЦДЕФГХИЙКЛМНОПЯРСТУЖВЬЫЗШЭЩЧ█";

export function letter(code: number): string {
  if (code >= 0xc0) code -= 0xc0;
  if (code >= 0x80) return " ";
  if (code < 0x20) return BLOCKS[code];
  return code < 0x60 ? String.fromCharCode(code) : RUSSIAN[code - 0x60];
}
