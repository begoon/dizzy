import { expect, test } from "bun:test";
import { readFileSync } from "node:fs";
import { join } from "node:path";
import { build, moved } from "./build";
import { Machine } from "./machine";

const recording = readFileSync(
  join(import.meta.dir, "playthrough.keys"),
  "utf8",
);

// Nothing but keys from the start of the program to its end.
test.each([
  ["exact", build()],
  ["relocated", build(moved)],
] as const)("the %s build can be played from start to finish", (_, program) => {
  const m = new Machine(program);
  const rooms = new Set<number>();
  const lives = new Set<number>();
  const apples: string[] = [];
  const left = m.play(recording, () => {
    rooms.add(m.room);
    lives.add(m.word("life_cell"));
    const eaten = m.row(6, 48, 2);
    if (apples.at(-1) !== eaten) apples.push(eaten);
  });

  expect(m.exited).toBe(true);
  expect(left).toBe(0);
  expect(m.messages.at(-2)).toBe("КЛЮЧ НА СТАРТ,МАШИНА РАБОТАЕТ");
  expect(m.messages.at(-1)).toContain('"DIZZY 7"');
  expect(rooms.size).toBe(19);
  expect(lives.size).toBe(1); // not one life lost
  expect(apples).toEqual(
    Array.from({ length: 17 }, (_, i) => String(i).padStart(2, "0")),
  );
}, 60_000);
