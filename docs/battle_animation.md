# Battle animation timing

## HP / MP bar drain speed

Gauge bars are generic "BAR_" objects (arm9): `Sub_0209AC94` = `bar_set(bar, newTarget, rate)`,
per-frame update at `0x0209B030`. The bar value is 20.12 fixed point and moves by `rate` per
frame (falling mode subtracts, rising mode adds; a negative rate is treated as 0).

`battle_hp_mp_bar_retarget` (overlay 2, `0x02242634`) runs for each battle unit slot and, when the
unit's HP (`unit+0x34`) or MP (`unit+0x3C`) differs from the bar target, calls `bar_set` with

    rate = round(4096.0 * 0.01 * (oldTarget - newValue))     ; 20.12 units per frame

so the bar drains by 1% of the change per frame: about 100 frames (~1.7 s) for any damage
amount. Verified from the disassembly (soft-float calls `0x02023CB0` int->float,
`0x020246D8` multiply, `0x02024358` float->int).

Editable constants (32-bit float literals in the overlay 2 literal pool):

| Address | Value | Meaning |
|---|---|---|
| `0x022427CC` | `0x3C23D70A` (0.01) | fraction of the change per frame. `0x3CA3D70A` (0.02) = twice as fast, `0x3D23D70A` (0.04) = four times |
| `0x022427C0` | `0x45800000` (4096.0) | 20.12 scale; leave alone |

The same pair appears at `0x02247E6C`/`0x02247E60` (a second bar-update function in
`unknown_02243A6C.s`, which also calls `bar_set` at `0x02247C5C`, `0x02247CEC`, `0x02247DE8`), and
other 0.01 literals sit at `0x0223BE0C`, `0x02251248`, `0x02251748`. Other `bar_set` callers:
`0x0223BD24`/`0x0223BD6C` (`battle_draw_hp_text_a`), `0x020B8E3C`, `0x02113698`.
Not boot-tested: patching `0x022427CC` is the first thing to try.

## Sprite animation speed (attack / effect animations)

Battle sprites are the same "objects" used everywhere in arm9 (`obj_create`, `0x020849AC`), animated
with the standard NNS cell-animation player (`SPR_NANR.PAK` data):

1. `obj_tick_list` (`0x02085C28`) runs `obj_tick` (`0x02085C60`) for every object in three lists each frame.
2. `obj_tick` calls `nns_anim_tick(obj+0x48, obj+0xBC)` unless `obj+0x28` bit 0 (paused) is set.
3. `nns_anim_tick` (`0x02029110`) adds `frames * controllerSpeed` (20.12 fixed point) to the
   animation clock and steps to the next frame whenever the clock reaches the frame's duration.
   Anything waiting on "animation finished" follows automatically.

`obj+0xBC` is the per-object tick, 0x1000 = 1.0 frame per game frame. `obj_create` initialises it
with `mov r0, #0x1000` at **`0x02084BAC`** (`01 0A A0 E3`). `obj_set_anim_speed`
(`0x02085648`, `handle, speed`) overwrites it; only the field actor update calls it (every
frame: 0x1000, or 0x1800 while running), so field actors are unaffected by the default.

### 2x speed
Change the word at `0x02084BAC` to `02 0A A0 E3` (`mov r0, #0x2000`). Every sprite animation that
keeps the default then runs at 2x: battle attack/effect/Digimon animations plus menu and UI sprite
animations (cursors, icons). Field actors keep their own speed. Other values: `0x1800` = 1.5x,
`0x4000` = 4x. For battle only, leave the default alone and call
`obj_set_anim_speed(handle, 0x2000)` after each battle object is created (spawn sites are in
overlay 2, e.g. the setup around `0x02245874`). Boot test: `build/test_anim2x.nds` (patch not committed).

Not affected: fixed-length waits counted in frames (the 50-frame waits below), HP bar drain, camera
moves, sound, and battle effect timing stored in `BTLEFF.BIN`. Edit those separately.

## Other battle timers found

- `0x0223C800` effect state machine: two 50-frame (`cmp #50`) waits at `0x0223C8B0` and `0x0223C968`.
- `0x0223DFA8`: 6-frame counter. `0x02241810`, `0x02241B04`, `0x02241B4C`: 6-frame counters in
  `battle_result_screen`.
- Effect scripts live in `BTLEFF.BIN` (table of u32 offsets into itself, entries are small
  command records) and `BTLEFFPK.PAK` (FRMD/NARC graphics); loaded by `battle_load_effect_data`
  (`0x0223F188`). The command format is not decoded yet.
