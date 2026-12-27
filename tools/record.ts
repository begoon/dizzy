// Records tests/playthrough.keys as a video with sound and captions:
//
//   bun tools/record.ts <out.mp4> [seconds]
//
// Runs on the emulator of a neighbouring checkout of begoon/rk86-js (or
// $RK86_JS), at the speed of the real machine. Needs ffmpeg, and uv for the
// captions. The emulator has no timer chip, so the sound is made here from
// what the game writes to it.
import { mkdtempSync, readFileSync, rmSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import { build } from "../tests/build";
import { KEY } from "../tests/machine";

const ROOT = join(import.meta.dir, "..");
const RK86 = process.env.RK86_JS ?? join(ROOT, "../rk86-js");
const { buildMachine, FILES } = await import(join(RK86, "tools/screens/machine.ts"));
const { installCanvasShim, ShimCanvas } = await import(join(RK86, "tools/screens/canvas_shim.ts"));
const { CanvasRenderer } = await import(join(RK86, "src/lib/web/renderer.ts"));
const FileParser = await import(join(RK86, "src/lib/core/rk86_file_parser.ts"));

const FPS = 25;
const SCALE = 2;
const CAPTION_HEIGHT = 56;
const SAMPLE_RATE = 48000;
const READ_MESSAGE_S = 2.5; // before a key answers a message
const READ_BAG_S = 0.7; // before every key in the bag
const LAST_FRAME_S = 4;
const NONE = 0xff;

const [out, limit] = process.argv.slice(2);
if (!out) {
  console.error("usage: bun tools/record.ts <out.mp4> [seconds]");
  process.exit(2);
}

// --- the recording: a key for every poll, and what each stretch leads to ---
const CODES: Record<string, number> = {
  L: KEY.left, R: KEY.right, U: KEY.up, Z: KEY.z, X: KEY.x, F: KEY.fire, ".": NONE,
};
const keys: number[] = [];
const events: { at: number; text: string }[] = [];
for (const line of readFileSync(join(ROOT, "tests/playthrough.keys"), "utf8").split("\n")) {
  if (line.startsWith(";")) {
    if (events.length || line.startsWith("; комната 14"))
      events.push({ at: keys.length, text: line.slice(2) });
  } else
    for (const [, key, count] of line.matchAll(/(\S)(\d+)/g))
      for (let i = 0; i < +count; i++) keys.push(CODES[key]);
}
const isRoom = (text: string) => text.startsWith("комната");
const captions: { at: number; text: string }[] = events.map(({ at }, i) => {
  const room = events.slice(0, i + 1).findLast((e) => isRoom(e.text))!.text.split(";")[0];
  const goal = events.slice(i + 1).find((e) => !isRoom(e.text) || e.text.includes(";"));
  const next = goal?.text.split("; ")
    .filter((t) => !isRoom(t) && !t.startsWith("появился")).join("; ")
    .replace("; взять: ", ", ");
  return { at, text: `${room[0].toUpperCase()}${room.slice(1)}  →  ${next ?? "запустить машину"}` };
});

// --- the machine ---
installCanvasShim();
const canvas = new ShimCanvas(0, 0);
const machine = buildMachine(canvas);
const { cpu, memory, runner, screen } = machine;
screen.color_mode = "color1";
screen.tv_crop = false;
screen.scale_x = screen.scale_y = SCALE;
memory.load_file(FileParser.parse_rk86_binary("mon32.bin", [...readFileSync(join(FILES, "mon32.bin"))]));
runner.run_until(runner.FREQ);

const program = build();
for (let at = 0; at < 0x7600; at++) memory.write_raw(at, program.memory[at]);
cpu.jump(0);

const MON_KEY = 0xf81b;
const MON_START = 0xf800;
const waitPress = program.address("wait_press");
const bagLoop = program.address("bag_loop");
const word = (at: number) => memory.read_raw(at) | (memory.read_raw(at + 1) << 8);
/** Is the keyboard polled from the CALL at this address? */
const polledFrom = (call: number) =>
  [0, 2, 4, 6, 8].some((i) => word(cpu.sp + i) === call + 3);

let polls = 0;
let finished = 0;
let waiting = 0; // since this tick
let answer: { pc: number; sp: number; key: number } | undefined;
const sounds: { tick: number; tone?: number; length?: number }[] = [];

function poll(): number {
  const message = polledFrom(waitPress);
  if (message || polledFrom(bagLoop)) {
    waiting ||= runner.total_ticks;
    const pause = message ? READ_MESSAGE_S : READ_BAG_S;
    if (runner.total_ticks - waiting < pause * runner.FREQ) return NONE;
  }
  waiting = 0;
  return polls < keys.length ? keys[polls++] : NONE;
}

// The monitor scans the keyboard as usual, then its answer is replaced.
const instruction = cpu.instruction.bind(cpu);
cpu.instruction = () => {
  if (answer && cpu.pc === answer.pc && cpu.sp === answer.sp) {
    cpu.set_a(answer.key);
    answer = undefined;
  }
  if (cpu.pc === MON_KEY) answer = { pc: word(cpu.sp), sp: cpu.sp + 2, key: poll() };
  if (cpu.pc === MON_START) finished ||= runner.total_ticks;
  return instruction();
};
const write = memory.write.bind(memory);
memory.write = (at: number, value: number) => {
  const tick = runner.total_ticks;
  if (at === 0xa000) sounds.push({ tick, tone: (value || 256) * 256 });
  else if (at === 0xa002) sounds.push({ tick, length: value });
  else if (at === 0xa003) sounds.push({ tick, tone: 0 });
  write(at, value);
};

// --- sound: channel 0 is a square wave of the CPU clock, channel 1 divides the
// clock by 4500h and channel 2 counts that down while the tone is heard ---
function renderSound(start: number, seconds: number): Float32Array {
  const OVER = 8;
  const samples = new Float32Array(Math.ceil(seconds * SAMPLE_RATE));
  const step = runner.FREQ / SAMPLE_RATE / OVER;
  let next = 0, tone = 0, until = 0, phase = 0, low = 0;
  for (let i = 0; i < samples.length; i++) {
    let sum = 0;
    for (let j = 0; j < OVER; j++) {
      const tick = start + (i * OVER + j) * step;
      for (; next < sounds.length && sounds[next].tick <= tick; next++) {
        const { tone: t, length } = sounds[next];
        if (t !== undefined) tone = t;
        if (length !== undefined) until = tick + length * 0x4500;
      }
      if (!tone || tick >= until) continue;
      phase = (phase + step / tone) % 1;
      sum += phase < 0.5 ? 1 : -1;
    }
    const value = (sum / OVER) * 0.2;
    low += (value - low) * 0.5;
    samples[i] = low;
  }
  return samples;
}

function run(command: string[]) {
  const { exitCode } = Bun.spawnSync(command, { stdout: "inherit", stderr: "inherit" });
  if (exitCode !== 0) throw new Error(`${command[0]} exited with ${exitCode}`);
}

const dir = mkdtempSync(join(tmpdir(), "dizzy-record-"));
try {
  const renderer = new CanvasRenderer();
  renderer.connect(machine);
  // let the game set the display up, the size of the picture is known then
  runner.run_until(runner.total_ticks + runner.FREQ / 2);
  const start = runner.total_ticks;
  renderer.update();
  const { width, height } = canvas;

  const texts = [...new Set(captions.map((c) => c.text))];
  const job = join(dir, "captions.json");
  writeFileSync(job, JSON.stringify({ dir, width, height: CAPTION_HEIGHT, captions: texts }));
  run(["uv", "run", "-q", "--no-project", "--with", "pillow", "python", join(RK86, "tools/record/captions.py"), job]);
  const strips = texts.map((_, i) => new Uint8Array(readFileSync(join(dir, `${i}.raw`))));

  const total = height + CAPTION_HEIGHT;
  const silent = join(dir, "silent.mp4");
  const encoder = Bun.spawn(
    ["ffmpeg", "-y", "-loglevel", "error", "-f", "rawvideo", "-pix_fmt", "rgba", "-s", `${width}x${total}`,
      "-r", `${FPS}`, "-i", "-", "-c:v", "libx264", "-crf", "18", "-preset", "medium", "-tune", "animation",
      "-pix_fmt", "yuv420p", silent],
    { stdin: "pipe", stderr: "inherit" },
  );
  let frames = 0;
  let caption = 0;
  const frame = new Uint8Array(width * total * 4);
  while (!limit || frames < +limit * FPS) {
    if (finished && runner.total_ticks > finished + LAST_FRAME_S * runner.FREQ) break;
    if (frames > 3600 * FPS) throw new Error("the game does not end");
    frames++;
    if (!finished) {
      runner.run_until(start + (frames * runner.FREQ) / FPS);
      renderer.update();
      if (canvas.width !== width || canvas.height !== height)
        console.log(`frame ${frames}: the screen is ${canvas.width}x${canvas.height}`);
      else frame.set(canvas.data);
    } else runner.total_ticks += runner.FREQ / FPS; // hold the last picture
    while (caption + 1 < captions.length && captions[caption + 1].at < polls) caption++;
    frame.set(strips[texts.indexOf(captions[caption].text)], width * height * 4);
    encoder.stdin.write(frame.slice());
    await encoder.stdin.flush();
  }
  encoder.stdin.end();
  if ((await encoder.exited) !== 0) throw new Error("ffmpeg could not encode the frames");

  const seconds = frames / FPS;
  const sound = join(dir, "sound.f32");
  writeFileSync(sound, new Uint8Array(renderSound(start, seconds).buffer));
  run(["ffmpeg", "-y", "-loglevel", "error", "-i", silent, "-f", "f32le", "-ar", `${SAMPLE_RATE}`, "-ac", "1", "-i", sound,
    "-c:v", "copy", "-c:a", "aac", "-b:a", "96k", "-movflags", "+faststart", "-shortest", out]);
  console.log(`${out}: ${seconds.toFixed(0)} s, ${width}x${total}, ${polls}/${keys.length} keys, ` +
    `${finished ? "the game is won" : "not finished"}, ${(Bun.file(out).size / 2 ** 20).toFixed(1)} MB`);
} finally {
  rmSync(dir, { recursive: true, force: true });
}
process.exit(0);
