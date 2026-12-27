// Draws the map of the game, all rooms as they are when it starts:
//
//   bun tools/map.ts <out.png>
//
// The rooms are drawn by the game itself, on the emulator of a neighbouring
// checkout of begoon/rk86-js (or $RK86_JS). The game hides most of the objects
// and apples behind the scenery, so they are drawn once more on top of it.
import { readFileSync, writeFileSync } from "node:fs";
import { join } from "node:path";
import { build } from "../tests/build";

const RK86 = process.env.RK86_JS ?? join(import.meta.dir, "../../rk86-js");
const { buildMachine, FILES } = await import(join(RK86, "tools/screens/machine.ts"));
const { installCanvasShim, ShimCanvas } = await import(join(RK86, "tools/screens/canvas_shim.ts"));
const { encodePng } = await import(join(RK86, "tools/screens/png.ts"));
const { CanvasRenderer } = await import(join(RK86, "src/lib/web/renderer.ts"));
const FileParser = await import(join(RK86, "src/lib/core/rk86_file_parser.ts"));

const out = process.argv[2];
if (!out) {
  console.error("usage: bun tools/map.ts <out.png>");
  process.exit(2);
}

// As room_exits puts them: 19 is left of 5, 18 right of 4, 17 under 15.
const MAP = [
  [0, 1, 2, 3, 4, 18],
  [19, 5, 6, 7, 8, 0],
  [0, 9, 10, 11, 12, 0],
  [0, 13, 14, 15, 16, 0],
  [0, 0, 0, 17, 0, 0],
];
const SCALE = 2;
const GAP = 8 * SCALE;
const BACKGROUND = [0x30, 0x30, 0x38, 0xff];

const WIDTH = 78;
const SCREEN = 0x6000;
// the part of the screen a room takes; its name goes into the first line
const LEFT = 8, TOP = 8, COLUMNS = 64, LINES = 26;
const WHITE = 0x8d;

const APPLE = [0x00, 0x70, 0x00];
const OBJECT = [0x90, 0x00, 0x90];
const OBJECTS = 16, OBJECT_SIZE = 0x40;

installCanvasShim();
let marked = 0;
const program = build();

type Glyph = { line: number; column: number; code: number };

/** Objects and apples lying in the room: what to draw, and on what colour. */
function marks(room: number): { colour: number[]; glyphs: Glyph[] }[] {
  const { memory } = program;
  const found = [];
  for (let i = 0; i < OBJECTS; i++) {
    const object = program.address("objects") + i * OBJECT_SIZE;
    for (const apple of [true, false]) {
      const [y, x, where, flag] = memory.subarray(object + (apple ? 0x18 : 0x1c));
      if (where !== room || flag !== 0) continue;
      // a sprite goes from the bottom line up, see `sprite` and `place`
      const glyphs: Glyph[] = [];
      let line = 33 - y, column = 7 + x;
      for (let at = apple ? program.address("sprite_apple") : object + 0x20; memory[at] !== 0xfe; at++) {
        const code = memory[at];
        if (code === 0x0d) [line, column] = [line - 1, 7 + x];
        else {
          const seen = code >= 0xc0 ? code - 0xc0 : code < 0x80 ? code : 0;
          if (seen && seen !== 0x20) glyphs.push({ line, column, code: seen });
          column++;
        }
      }
      if (!apple) {
        const name = [...memory.subarray(object, object + 0x11)].filter((code) => code < 0x80);
        while (name[0] === 0x20) name.shift();
        while (name.at(-1) === 0x20) name.pop();
        const top = Math.min(...glyphs.map((g) => g.line)) - 1;
        const left = Math.min(7 + x, LEFT + COLUMNS - name.length);
        name.forEach((code, j) => glyphs.push({ line: top, column: left + j, code }));
      }
      found.push({ colour: apple ? APPLE : OBJECT, glyphs });
    }
  }
  return found;
}

function drawRoom(room: number) {
  const canvas = new ShimCanvas(0, 0);
  const machine = buildMachine(canvas);
  const { cpu, memory, runner, screen } = machine;
  screen.color_mode = "color1";
  screen.tv_crop = false;
  screen.scale_x = screen.scale_y = SCALE;
  memory.load_file(FileParser.parse_rk86_binary("mon32.bin", [...readFileSync(join(FILES, "mon32.bin"))]));
  runner.run_until(runner.FREQ);
  for (let at = 0; at < 0x7600; at++) memory.write_raw(at, program.memory[at]);
  cpu.jump(0);
  runner.run_until(runner.total_ticks + runner.FREQ / 2); // sets the display up

  const at = program.address(`room_${room}`);
  memory.write_raw(program.address("room"), at & 255);
  memory.write_raw(program.address("room") + 1, at >> 8);
  cpu.sp = 0x76cf;
  cpu.jump(program.address("enter_room"));
  // draw_room shows the finished room, then adds Dizzy: stop between the two
  const until = (pc: number) => {
    for (let i = 0; cpu.pc !== pc; i++) {
      if (i > 1e6) throw new Error(`room ${room}: never at ${pc.toString(16)}`);
      cpu.instruction();
    }
  };
  until(program.address("v_show"));
  until(memory.read_raw(cpu.sp) | (memory.read_raw(cpu.sp + 1) << 8));

  const name = [...program.memory.subarray(at + 1, at + 0x12)].filter((code) => code < 0x80);
  while (name[0] === 0 || name[0] === 0x20) name.shift();
  const label = [WHITE, ...`${room}`].map((c) => (typeof c === "string" ? c.charCodeAt(0) : c));
  const line = SCREEN + TOP * WIDTH + LEFT;
  for (let i = 0; i < 2 * WIDTH - LEFT; i++) memory.write_raw(line + i, 0);
  [...label, 0x20, ...name].forEach((code, i) => memory.write_raw(line + i, code));
  memory.write_raw(line + WIDTH, WHITE);

  const renderer = new CanvasRenderer();
  renderer.connect(machine);
  renderer.update();
  const { width, height } = canvas;
  const data = canvas.data.slice();

  // the marks: white on their colour, taken from a screen with nothing else
  const cellWidth = width / WIDTH, cellHeight = height / 35;
  for (const { colour, glyphs } of marks(room)) {
    for (let i = 0; i < 35 * WIDTH; i++) memory.write_raw(SCREEN + i, 0);
    memory.write_raw(SCREEN, WHITE);
    for (const { line, column, code } of glyphs) memory.write_raw(SCREEN + line * WIDTH + column, code);
    renderer.update();
    const lines = new Map<number, number[]>();
    for (const { line, column } of glyphs) lines.set(line, [...(lines.get(line) ?? []), column]);
    for (const [line, columns] of lines)
      for (let y = line * cellHeight; y < (line + 1) * cellHeight; y++)
        for (let x = Math.min(...columns) * cellWidth; x < (Math.max(...columns) + 1) * cellWidth; x++) {
          const at = (y * width + x) * 4;
          data.set(canvas.data[at] ? [0xff, 0xff, 0xff] : colour, at);
        }
    marked++;
  }
  return { width, height, data };
}

const rooms = new Map(MAP.flat().filter(Boolean).map((room) => [room, drawRoom(room)]));
const [{ width, height }] = rooms.values();
const cellWidth = width / WIDTH, cellHeight = height / 35;
const tileWidth = COLUMNS * cellWidth, tileHeight = LINES * cellHeight;
const image = {
  width: MAP[0].length * (tileWidth + GAP) + GAP,
  height: MAP.length * (tileHeight + GAP) + GAP,
  data: new Uint8ClampedArray(0),
};
image.data = new Uint8ClampedArray(image.width * image.height * 4);
for (let i = 0; i < image.data.length; i += 4) image.data.set(BACKGROUND, i);
MAP.forEach((row, y) =>
  row.forEach((room, x) => {
    if (!room) return;
    const from = rooms.get(room)!;
    for (let line = 0; line < tileHeight; line++) {
      const start = ((TOP * cellHeight + line) * width + LEFT * cellWidth) * 4;
      const to = ((GAP + y * (tileHeight + GAP) + line) * image.width + GAP + x * (tileWidth + GAP)) * 4;
      image.data.set(from.data.subarray(start, start + tileWidth * 4), to);
    }
  }),
);
writeFileSync(out, encodePng(image));
console.log(`${out}: ${rooms.size} rooms, ${marked} objects and apples, ${image.width}x${image.height}`);
process.exit(0);
