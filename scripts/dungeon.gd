extends Node3D

const BLOCK = preload("res://addons/level_block/level_block_node.gd")
const DIRS: Array[Vector2i] = [Vector2i(0,-1), Vector2i(1,0), Vector2i(0,1), Vector2i(-1,0)]
const HEADINGS = ["N", "E", "S", "W"]
const FACES = ["north_face", "east_face", "south_face", "west_face"]
const CELL_SIZE := 2.0

@onready var player: Node3D = $Player
@onready var door = $InteractiveObjects/Door
@onready var shrine = $InteractiveObjects/Shrine
@onready var compass: Label = $HUD/Root/Top/Content/Compass
@onready var map_label: Label = $HUD/Root/Map/Content/MapText
@onready var objective: Label = $HUD/Root/Bottom/Content/Objective
@onready var status: Label = $HUD/Root/Bottom/Content/Status

var cells: Dictionary = {}
var visited: Dictionary = {}
var cell := Vector2i.ZERO
var facing := 0
var steps := 0
var motion: Tween
var map_min := Vector2i.ZERO
var map_max := Vector2i.ZERO

func _ready() -> void:
	cell = grid_pos(player.global_position)
	facing = posmod(roundi(-player.global_rotation.y / (PI / 2.0)), 4)
	map_min = cell
	map_max = cell
	for block in $Level.get_children():
		if block is BLOCK:
			var p := grid_pos(block.global_position)
			cells[p] = block
			map_min = Vector2i(mini(map_min.x, p.x), mini(map_min.y, p.y))
			map_max = Vector2i(maxi(map_max.x, p.x), maxi(map_max.y, p.y))
	map_min -= Vector2i.ONE
	map_max += Vector2i.ONE
	visited[cell] = true
	update_hud("Find the sealed door, then investigate the shrine.")

func grid_pos(p: Vector3) -> Vector2i:
	return Vector2i(roundi(p.x / CELL_SIZE), roundi(p.z / CELL_SIZE))

func world_pos(p: Vector2i) -> Vector3:
	return Vector3(p.x * CELL_SIZE, player.global_position.y, p.y * CELL_SIZE)

func door_cell() -> Vector2i:
	return grid_pos(door.global_position)

func shrine_cell() -> Vector2i:
	return grid_pos(shrine.global_position)

func passage_open(origin: Vector2i, direction: Vector2i) -> bool:
	var target := origin + direction
	if not cells.has(origin) or not cells.has(target):
		return false
	var index := DIRS.find(direction)
	if index < 0:
		return false
	return int(cells[origin].get(FACES[index])) < 0 and int(cells[target].get(FACES[(index + 2) % 4])) < 0

func _unhandled_key_input(event: InputEvent) -> void:
	if not event is InputEventKey or not event.pressed:
		return
	if event.keycode == KEY_R and not event.echo:
		get_tree().reload_current_scene()
		return
	if motion != null and motion.is_running():
		return
	match event.keycode:
		KEY_W, KEY_UP: move_to(DIRS[facing])
		KEY_S, KEY_DOWN: move_to(-DIRS[facing])
		KEY_Q: move_to(DIRS[posmod(facing - 1,4)])
		KEY_E: move_to(DIRS[posmod(facing + 1,4)])
		KEY_A, KEY_LEFT: turn(-1)
		KEY_D, KEY_RIGHT: turn(1)
		KEY_SPACE, KEY_ENTER:
			if not event.echo:
				interact()

func move_to(direction: Vector2i) -> void:
	var target := cell + direction
	if not passage_open(cell, direction):
		update_hud("A solid wall blocks your way.")
		return
	if target == door_cell() and not door.opened:
		update_hud("The door is closed. Face it and press Space.")
		return
	if target == shrine_cell():
		update_hud("A stone pedestal blocks the way. Face it and press Space.")
		return
	cell = target
	steps += 1
	visited[cell] = true
	motion = create_tween().set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN_OUT)
	motion.tween_property(player, "global_position", world_pos(cell), 0.22)
	update_hud("You advance one square.")

func turn(amount: int) -> void:
	facing = posmod(facing + amount,4)
	motion = create_tween().set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN_OUT)
	motion.tween_property(player, "rotation:y", player.rotation.y - amount * PI / 2.0, 0.18)
	update_hud("You turn %s." % ("right" if amount > 0 else "left"))

func interact() -> void:
	var target := cell + DIRS[facing]
	if not passage_open(cell, DIRS[facing]):
		update_hud("There is nothing to interact with here.")
		return
	if target == door_cell() and not door.opened:
		motion = door.open()
		update_hud("The old gate slides into the ceiling.")
	elif target == shrine_cell():
		if shrine.activated:
			update_hud("The shrine is already awake. Test complete; continue exploring or press R.")
			return
		shrine.activate()
		update_hud("The crystal awakens. A new adventure event has been triggered.")
	else:
		update_hud("There is nothing to interact with here.")

func update_hud(message: String) -> void:
	compass.text = "Facing %s   |   Grid %d,%d   |   Steps %d" % [HEADINGS[facing],cell.x,cell.y,steps]
	objective.text = "TEST COMPLETE — Shrine activated" if shrine.activated else ("Objective: Investigate the shrine" if door.opened else "Objective: Find and open the door")
	status.text = message
	var lines := PackedStringArray()
	for z in range(map_min.y, map_max.y + 1):
		var line := ""
		for x in range(map_min.x, map_max.x + 1):
			var p := Vector2i(x,z)
			if p == cell:
				line += "@ "
			elif not visited.has(p) and not is_adjacent_to_visited(p):
				line += "  "
			elif not cells.has(p):
				line += "# "
			elif p == door_cell():
				line += (". " if door.opened else "+ ")
			elif p == shrine_cell():
				line += "* "
			else:
				line += ". "
		lines.append(line)
	map_label.text = "\n".join(lines)

func is_adjacent_to_visited(p: Vector2i) -> bool:
	for d in DIRS:
		if visited.has(p + d):
			return true
	return false
