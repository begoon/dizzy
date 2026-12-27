// Assembles src/ and resolves its labels; can also move the code around.
import { readFileSync } from "node:fs";
import { join } from "node:path";
import { asm, symbolTable } from "asm8080";

const SRC = join(import.meta.dir, "../src");

export type Edit = (text: string, file: string) => string;

export interface Program {
  memory: Uint8Array;
  address: (label: string) => number;
}

export function build(edit: Edit = (text) => text): Program {
  const read = (file: string) =>
    edit(readFileSync(join(SRC, file), "utf8"), file);
  const options = {
    file: "dizzy.asm",
    readInclude: (path: string) => ({ resolvedFile: path, source: read(path) }),
  };
  const source = read("dizzy.asm");
  const memory = new Uint8Array(0x10000);
  for (const { start, data } of asm(source, options)) memory.set(data, start);
  const symbols = new Map<string, number>();
  for (const row of symbolTable(source, options).split("\n")) {
    const [name, value] = row.trim().split(/\s+/);
    if (value) symbols.set(name, parseInt(value, 16));
  }
  return {
    memory,
    address(label) {
      const value = symbols.get(label.toUpperCase());
      if (value === undefined) throw new Error(`no label ${label}`);
      return value;
    },
  };
}

/** Leftovers nobody reads, up to the next blank line or label. */
const LEFTOVER = /^; Остаток прежней[^\n]*\n(?: +db [^\n]*\n)+/gm;

/**
 * The same program at other addresses: the leftovers are dropped, a byte is
 * put after every RET and JMP, every room starts two bytes later.
 */
export const moved: Edit = (text, file) => {
  if (file === "dizzy.asm" || file === "title.asm" || file === "tables.asm")
    return text;
  if (file === "objects.asm") return text;
  if (file.startsWith("rooms"))
    return text
      .replace(LEFTOVER, "")
      .replace(/org +([0-9A-F]+)h/g, (_, at) =>
        `org 0${(parseInt(at, 16) + 2).toString(16)}h`,
      );
  return text
    .replace(/^stale_objects:[^]*/m, "")
    .replace(/^(handlers_\d+_stale|stale_\w+):[^\n]*\n(?: +d[bws] [^\n]*\n)*/gm, "")
    .replace(/^.*\b(ret|jmp .*)$/gm, (line) =>
      line.startsWith(";") ? line : `${line}\n  db 0`,
    );
};
