# Experiment 001 — Passage playground

A little corridor with nine side rooms, built from editable Godot scenes. The original Quiet Vault is unchanged. Open playground.tscn and press F6 (or F5 for the new default scene).

## Play

W/S moves, A/D turns, Q/E strafes, Space interacts, K uses the silver key, R restarts. The two tick boxes give or remove test items. No actual inventory is needed yet.

Start facing north at bay 1. Move east along the main corridor (E strafe while facing north) to visit each bay. The number in the top bar tells you which bay you are in. Move north to enter a bay and south to return.

| Bay | What to try |
|---|---|
| 1 | Walk through the arch. |
| 2 | Walk through the broken wall. |
| 3 | Try moving forward while closed; press Space to open, cross, turn around and close it from the far side. |
| 4 | Try Space and K without the key; tick Silver key, face the door and press K, then Space. Remove the key: the door stays unlocked. |
| 5 | Try the gate; return to bay 3, face SOUTH, press Space at the wall lever. Go back to bay 5 and cross the opened gate. Toggle the lever again to close. |
| 6 | Try walking into the wall, then press Space to reveal the passage. |
| 7 | Walk straight through the wall. |
| 8 | Try without the ring; tick Moon ring and walk through. The wall still looks solid. Removing the ring blocks return until restored. |
| 9 | Walk north through the arch; try returning south. Press R to escape this intentionally one-way dead end. |

## Editing

The Level contains native LevelBlock cells. The Passages group contains reusable native scenes with Inspector properties for interaction, access, required ID, initial state and one-way direction. Their position is the shared edge midpoint and their local -Z points in the permitted direction. Leave both adjoining cell faces open; the boundary supplies the visible wall/door and controls movement. The lever is also an editable scene. No runtime dungeon layout generation in this experiment.

## Rough edges

Instant open/close (no animation), a flat grid, a simple item/flag test panel and one key-use command. No inventory, combat, random generation, traps, or production visuals. These are intentionally limited to this experiment. Test fixtures use simple string identifiers; future definitions may come from data files. The old dungeon's scripts are untouched; the exploration controller here is a small experiment, not a commitment to two production controllers.

## Verification

Run `godot --headless --path . -s tests/test_passages.gd` with the same Godot version used for the project (after editor import if necessary). A nonzero exit means a failed check. Follow the play table to check visual and interaction behaviour.

The authored topology was checked when the scene was built. The GDScript tests, editor import and actual gameplay require a Godot executable and have not been run by the authoring environment. Record observed results in LEARNINGS.md after playing, rather than treating this experiment as proven.
