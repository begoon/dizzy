import { describe, expect, test } from "bun:test";
import { readFileSync } from "node:fs";
import { join } from "node:path";
import { build, moved } from "./build";
import { KEY, Machine } from "./machine";

const original = new Uint8Array(
  readFileSync(join(import.meta.dir, "../original/dizzy75.rkr")),
);
const exact = build();
const relocated = build(moved);

test("the source gives the published program", () => {
  expect([...original.subarray(0, 4)]).toEqual([0, 0, 0x75, 0xff]);
  expect(
    Buffer.compare(exact.memory.subarray(0, 0x7600), original.subarray(4, 0x7604)),
  ).toBe(0);
});

test("the relocated build is really different", () => {
  for (const label of ["finale", "sprite", "bag", "load_game", "room_7"])
    expect(relocated.address(label)).not.toBe(exact.address(label));
});

test("both builds play a long session alike", () => {
  const session = (program: typeof exact) => {
    const m = new Machine(program);
    const log: string[] = [];
    const note = () =>
      log.push(`${m.room} ${m.at("dizzy_x")},${m.at("dizzy_y")} ${m.at("mode")}\n${m.screen()}`);
    m.frames(500), note();
    m.hold(KEY.left, 700), note();
    m.hold(KEY.right, 1500), note();
    m.hold(KEY.x, 900), note();
    m.press(KEY.fire, KEY.fire), m.frames(20), note();
    for (let room = 1; room <= 19; room++) {
      m.go(room, 20, 12), m.frames(150), note();
      m.hold(KEY.z, 200), note();
    }
    return log;
  };
  const log = session(exact);
  expect(new Set(log).size).toBeGreaterThan(30);
  expect(session(relocated)).toEqual(log);
});

for (const [name, program] of [["exact", exact], ["relocated", relocated]] as const)
  describe(name, () => {
    const at = (room: number, x: number, y: number) => {
      const m = new Machine(program);
      m.go(room, x, y);
      // a place where he can stand
      expect([m.room, m.at("dizzy_x"), m.at("dizzy_y")]).toEqual([room, x, y]);
      return m;
    };

    test("starts in room 14 and walks left into room 13", () => {
      const m = new Machine(program);
      expect(m.room).toBe(14);
      expect(m.row(4)).toContain("САМОЕ НАЧАЛО");
      m.frames(400);
      m.hold(KEY.left, 700);
      expect(m.room).toBe(13);
      expect(m.row(4)).toContain("ПЯТНИЦА 13");
    });

    test("five deaths start a new game", () => {
      const m = at(14, 25, 2);
      m.set("cave_open", 0x55);
      let deaths = 0;
      while (m.at("cave_open") && deaths < 10) {
        m.set("dead", 0xff);
        m.frames(3);
        deaths++;
      }
      expect(deaths).toBe(5);
    });

    test("the skull buys immortality", () => {
      const m = at(17, 7, 7);
      expect(m.give("obj_skull")).toEqual([
        "ЗА ЭТОТ ЧЕРЕП ДАЮ ТЕБЕ БЕССМЕРТИЕ",
      ]);
      const cell = m.word("life_cell");
      m.set("dead", 0xff);
      m.frames(3);
      expect(m.word("life_cell")).toBe(cell);
    });

    test("the forester swaps the branch for the ladder", () => {
      const m = at(5, 15, 2);
      expect(m.flag("obj_ladder")).toBe(0x7f);
      expect(m.give("obj_branch")[0]).toContain("Я ДАРЮ ТЕБЕ ЛЕСТНИЦУ");
      expect(m.flag("obj_branch")).toBe(0x7f);
      expect(m.flag("obj_ladder")).toBe(0);
    });

    test("the ladder goes back to the bag where it is of no use", () => {
      const m = at(14, 25, 2);
      expect(m.give("obj_ladder").length).toBe(1);
      expect(m.flag("obj_ladder")).toBe(0x80);
      expect(m.at("bag_count")).toBe(1);
    });

    test("Denzil takes the wand and the book and gives the player", () => {
      const m = at(3, 17, 3);
      expect(m.flag("obj_player")).toBe(0x7f);
      expect(m.give("obj_wand")[0]).toContain("МЕНЯ ЗОВУТ DENZIL");
      expect(m.flag("obj_player")).toBe(0x7f);
      expect(m.give("obj_book")[0]).toContain("STEREOPLAYER");
      expect(m.flag("obj_player")).toBe(0);
    });

    test("two keys buy the cloak", () => {
      const m = at(18, 33, 4);
      m.give("obj_castle_key");
      expect(m.at("cloak_open")).toBe(0);
      m.give("obj_second_key");
      expect(m.at("cloak_open")).toBe(0xff);
    });

    test.each([
      ["castle key", 2, 18, 2, "obj_castle_key", "castle_open"],
      ["second key", 1, 5, 7, "obj_second_key", "lift_timer"],
      ["spade", 4, 43, 11, "obj_spade", "cave_open"],
      ["dynamite", 4, 15, 5, "obj_dynamite", "wall_blown"],
      ["skull", 6, 21, 1, "obj_skull", "skull_passage"],
    ] as const)("%s opens the way in room %i", (_, room, x, y, object, variable) => {
      const m = at(room, x, y);
      expect(m.at(variable)).toBe(0);
      m.give(object);
      expect(m.at(variable)).not.toBe(0);
      // and does nothing at the start
      const elsewhere = at(14, 25, 2);
      elsewhere.give(object);
      expect(elsewhere.at(variable)).toBe(0);
    });

    test("poison in the bag kills the spider of room 10", () => {
      const meet = (poison: boolean) => {
        const m = at(10, 37, 1);
        if (poison) m.carry("obj_poison");
        m.set("health_change", 0);
        m.set("spider_c_timer", 1);
        for (let i = 0; i < 3000 && !(m.at("health_change") & 0x7f); i++)
          m.frames(1);
        return [m.at("spider_c_timer") === 0x80, m.messages.join()];
      };
      expect(meet(false)).toEqual([false, ""]);
      expect(meet(true)).toEqual([true, "ПАУК ВРЕДИЛ ВАМ НЕДОЛГО"]);
    });

    test("without the cloak the machine room hurts", () => {
      const hurt = (cloak: boolean) => {
        const m = at(8, 44, 7);
        m.set("health_change", 0);
        if (cloak) m.carry("obj_cloak");
        m.frames(3);
        return (m.at("health_change") & 0x7f) > 0;
      };
      expect(hurt(false)).toBe(true);
      expect(hurt(true)).toBe(false);
    });

    test("the bag holds two objects", () => {
      const m = at(14, 25, 2);
      const pick = (object: string) => {
        const record = program.address(object) + 0x1c;
        m.memory.set([m.at("dizzy_y"), m.at("dizzy_x"), 14, 0], record);
        m.press(KEY.fire, KEY.up, KEY.fire);
        m.frames(1);
        return m.flag(object);
      };
      expect(pick("obj_wand")).toBe(0x80);
      expect(pick("obj_book")).toBe(0x80);
      expect(pick("obj_spade")).toBe(0);
      expect(m.at("bag_count")).toBe(2);
    });

    test("the start key wins only with 16 apples", () => {
      const start = (apples: string) => {
        const m = at(8, 49, 7);
        const counter = 0x6000 + 6 * 78 + 48;
        m.memory.set([...apples].map((c) => c.charCodeAt(0)), counter);
        m.give("obj_player");
        m.give("obj_fuel");
        expect(m.at("machine_parts")).toBe(2);
        return { reply: m.give("obj_start_key"), exited: m.exited };
      };
      expect(start("15")).toEqual({
        reply: ["НУЖНО СОБРАТЬ 16 ЯБЛОК !"],
        exited: false,
      });
      const won = start("16");
      expect(won.exited).toBe(true);
      expect(won.reply[1]).toContain('"DIZZY 7"');
    });

    test("the program cannot load its own recording: the tag byte is wrong", () => {
      const m = at(14, 25, 2);
      m.set("cave_open", 0x55);
      m.press(KEY.down, KEY.right, KEY.fire);
      m.frames(1);
      const tag = m.tape.indexOf(0xe6) + 1;
      expect(m.tape[tag]).toBe(0);

      const load = (tape: number[]) => {
        const other = at(14, 25, 2);
        other.tape = tape;
        other.press(KEY.down, KEY.left, KEY.fire);
        other.frames(1);
        return { cave: other.at("cave_open"), said: other.messages.join() };
      };
      const refused = load(m.tape);
      expect(refused.cave).toBe(0);
      expect(refused.said).not.toContain("LOADING OK");
      const loaded = load(m.tape.with(tag, 2));
      expect(loaded.cave).toBe(0x55);
      expect(loaded.said).toContain("LOADING OK");
    });
  });
