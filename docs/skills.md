# Skill table

650 records of 0x1E bytes (15 u16 words) at ARM9 `0x0212D9CA`, just before the species stat table. The index is
the skill id used by enemy records (`data/enemies.txt` words 13-16) and the species stats. Skill 1 is Frothy Spit
(boot-verified). `data/skills.txt` (`tools/skill_data.py export`) lists every record with its name; `make build`
applies edits.

| word | meaning |
|---|---|
| 0-5 | flags / target / animation data (not understood; hex in the text file) |
| 6-7 | message ids (2k, 2k+1) |
| 8 | name message id (always 969 + skill id) |
| 9 | description message id |
| 10-14 | gameplay numbers (probably cost, power, accuracy/priority, ...; for Frothy Spit 9, 12, 4, 0, 30) |

Words 10, 11 and 14 are being boot-tested with `build/test_skill_w*.nds` (Frothy Spit with one word set to 999).
Until then the names above are guesses.
