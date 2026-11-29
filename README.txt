THE QUIET VAULT — Editor Scene Test (v2)

1. Extract into a NEW folder (do not overwrite the old project).
2. In Godot 4.6 Project Manager, Import project.godot and open.
3. Open res://scenes/dungeon.tscn in the FileSystem panel. Select 3D.
4. Expand Level, Lighting and InteractiveObjects in the scene tree.
5. Press F5 to play. No external downloads needed.

The LevelBlock plugin is enabled in project.godot. If necessary, check
Project > Project Settings > Plugins > Level Block. All editor scripts,
texture picker, gizmo and navigation parser are bundled. The original
upstream example textures/demo are not bundled; this test reuses the
original test's stone atlas and a simplified default material.

EDITING
- Select a Cell_x_z under Level; Inspector exposes texture sheet, texture
  size and six face indices. -1 = open face; 0 = wall; 1 = floor;
  2 = ceiling; 3 = decorated wall. Texture size = 128 pixels.
- Grid spacing is 2 units on X/Z. Keep block rotation at zero, scale at
  one and Y at zero. Duplicate a block, move it by 2 units and open the
  two facing walls to connect it. Movement reads block locations and
  face values when the scene starts; there is no separate hardcoded map.
- Door and Shrine are reusable scene instances. Move their root nodes
  to cell centres. The door's physical panel is on the south face of
  its cell; its logical obstruction is the whole cell until opened.
  The test expects one Door and one Shrine with their existing names.
- Player is a scene instance with Camera3D. Move it to a free cell.
- Edit hud.tscn for actual Control nodes; door.tscn and shrine.tscn for
  mesh/material/light edits. Scripts control behaviour only. The level
  is not constructed by a runtime script. The LevelBlock @tool script
  generates its own mesh in the editor as intended by the plugin.
- This is still a small test, not a general multi-door or RPG framework.
  Grid checks are authoritative; LevelBlock physics collision is off.

CONTROLS
W/S or up/down move; A/D or left/right turn; Q/E strafe;
Space/Enter interact; R restart.

TEST ROUTE
Start (1,5), facing north. W -> (1,4), Space opens gate.
W -> (1,3), W -> (1,2), W -> (1,1), D turns east.
W -> (2,1), Space activates shrine at (3,1).
Crystal should turn green and objective should show TEST COMPLETE.
Wait for each movement/animation to finish. Try walking into a wall.

SOURCE / LICENCE
LevelBlock plugin derived from ReunMedia/godot-levelblock (master,
retrieved 30 November 2026), MIT licence in addons/level_block/LICENSE.
Editor scripts include small adaptations to the upstream texture picker,
icon formatting and tool annotations. Runtime node avoids allocating
rendering resources before entering the scene tree. Source:
https://github.com/ReunMedia/godot-levelblock

VALIDATION
Scene paths, node parents, resource references, map connectivity and test
route checked statically. Godot cannot be executed in the build environment;
editor import, rendering and gameplay have NOT been engine-tested.
