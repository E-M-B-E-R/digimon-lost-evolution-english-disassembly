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
| 10 | probably the user's cost (999 on an enemy's skill had no visible effect) |
| 11 | probably an effect/formula id rather than power: 12 (original) dealt normal damage, 24 and 999 both gave only 1 damage |
| 12-13 | not tested (Frothy Spit: 4, 0) |
| 14 | accuracy (verified: 999 made every enemy attack hit; originally 30) |
