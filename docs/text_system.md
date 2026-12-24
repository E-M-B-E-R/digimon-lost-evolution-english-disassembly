# Text / message system

Findings from Ghidra analysis of `arm9_02000000.bin` (names are Ghidra labels, addresses are RAM).

## Files
`data/MSG/MESPAK00-05.PAK` hold the game text as NUL-terminated, 4-byte aligned ASCII
(English patch). A pointer table at the start of each pack points to the strings.
`tools/extract_strings.py` dumps them to `text/*.tsv`.

| Pack | Content (observed) |
|---|---|
| 00 | names: places, items, boards, Digimon trees |
| 01 | hints / directions |
| 02 | Digimon descriptions |
| 03 | story dialogue (largest) |
| 04, 05 | more dialogue and UI text |

## Code
| Address | Name | Role |
|---|---|---|
| 020A5658 | `msg_load_pack` | loads a pack into a 24-byte slot; `"/MSG/" + MESPAKnn.PAK` built with `sprintf` |
| 02153694 | `msg_pack_name_table` | pack index -> filename (00,01,02,03,04,05) |
| 020A4940 | `msg_expand_escapes` | expands `^X` escapes into an output buffer |
| 020A4B64 | `msg_append_string` | appends a string to the output buffer |
| 020A51A4 | `msg_name_slot_ptr` | name slot N (42-byte entries) |
| 020ADA98 | `get_player_name_ptr` | player name (save data + 0x3B4) |
| 0202EA30 | `text_next_char` | reads next char (handles 2-byte codes) |
| 0201E7AC | `sprintf` | |
| 020A59C8 | `msg_alloc_slot` | first free slot of 8 (-1 if none) |
| 020A586C | `msg_get_string` | slot, index -> pointer to string in the loaded pack |
| 020A58A0 | `msg_get_string_paged` | like above; reloads the right page (`index / page_size`) first |
| 020A591C | `msg_set_page_size` | strings per page for a slot |
| 020A5818 | `msg_free_slot` | frees the pack buffer |
| 02106490 / 021066A8 / 02106554 | `msg_setup_pack3_slot6` / `msg_setup_pack5` / `msg_setup_pack4` | load a paged pack (page sizes 200 / 100 / 50) |

`msg_load_pack(slot, pack, page, mode)`: the third argument is a page number into the pack.

## Escape codes (`^` + char)
| Code | Meaning |
|---|---|
| `^0`..`^9` | name slot N: 42-byte NUL-terminated strings at 0x022329A0 + 42*N (`msg_name_slot_base_ptr`). Verified live: slot 0 = player name ("Shuu"), slot 1 = "boy" |
| `^P` `^p` `^O` `^o` | player name |
| `^N` `^n`, `^I` `^i`, `^B` `^b` | fixed name entries at 0x02232920 / 0x0223294A / 0x02232974 (exact meaning unconfirmed) |
| `^T` `^t` | icon/item entry (0x18 bytes) |
| `~xx` | skips the next two characters |

## Verified at runtime (melonDS + GDB)

`msg_expand_escapes(r0=input text, r1=output buffer, r2=size, r3=?)` was hit on the name-entry confirmation.
Input `So you're a ^1.\nIs your name ^0?` expanded to `So you're a boy.\nIs your name Shuu?`.
The `^N/^I/^B` entries at 0x02232920.. were empty in that scene, so their purpose is still unconfirmed.
