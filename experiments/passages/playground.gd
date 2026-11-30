extends Node3D
const GRID = preload("res://experiments/passages/grid.gd")
const HEADINGS = ["N", "E", "S", "W"]

@onready var player: Node3D = $Player
@onready var hud = $HUD
var grid = GRID.new()
var state: Dictionary = {"silver_key": false, "moon_ring": false, "gate_switch": false}
var cell := Vector2i.ZERO
var facing: int = 0
var motion: Tween
var switches: Dictionary = {}

func _ready() -> void:
	grid.build($Level, $Passages)
	cell = grid.grid_pos(player.global_position)
	facing = posmod(roundi(-player.global_rotation.y / (PI / 2.0)), 4)
	for switch_node in $Switches.get_children():
		var pair = grid.endpoints(switch_node)
		switches[grid.edge_key(pair[0], pair[1])] = switch_node
	hud.item_changed.connect(set_test_item)
	hud.restart_requested.connect(restart)
	refresh_visuals()
	update_hud("Explore the nine bays. The test panel gives you a key and ring.")

func restart() -> void:
	get_tree().reload_current_scene()

func set_test_item(id: String, value: bool) -> void:
	state[id] = value
	refresh_visuals()
	update_hud("Test items updated.")

func refresh_visuals() -> void:
	for boundary in grid.boundaries.values():
		boundary.sync_visual(state)
	for switch_node in switches.values():
		switch_node.sync_visual(state)

func _unhandled_key_input(event: InputEvent) -> void:
	if not event is InputEventKey or not event.pressed:
		return
	if event.keycode == KEY_R and not event.echo:
		restart()
		return
	if motion != null and motion.is_running():
		return
	match event.keycode:
		KEY_W, KEY_UP: move_to(GRID.DIRS[facing])
		KEY_S, KEY_DOWN: move_to(-GRID.DIRS[facing])
		KEY_Q: move_to(GRID.DIRS[posmod(facing - 1, 4)])
		KEY_E: move_to(GRID.DIRS[posmod(facing + 1, 4)])
		KEY_A, KEY_LEFT: turn(-1)
		KEY_D, KEY_RIGHT: turn(1)
		KEY_SPACE, KEY_ENTER:
			if not event.echo: interact()
		KEY_K:
			if not event.echo: use_key()

func move_to(direction: Vector2i) -> void:
	var target := cell + direction
	var reason: String = grid.blocked_reason(cell, target, state)
	if not reason.is_empty():
		update_hud(reason)
		return
	cell = target
	var destination := Vector3(cell.x * grid.cell_size, player.global_position.y, cell.y * grid.cell_size)
	motion = create_tween().set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN_OUT)
	motion.tween_property(player, "global_position", destination, 0.22)
	update_hud("You advance one square.")

func turn(amount: int) -> void:
	facing = posmod(facing + amount, 4)
	motion = create_tween().set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN_OUT)
	motion.tween_property(player, "rotation:y", player.rotation.y - amount * PI / 2.0, 0.18)
	update_hud("You turn %s." % ("right" if amount > 0 else "left"))

func interact() -> void:
	var target := cell + GRID.DIRS[facing]
	var switch_node = switches.get(grid.edge_key(cell, target))
	if switch_node != null:
		state[switch_node.flag_id] = not bool(state.get(switch_node.flag_id, false))
		refresh_visuals()
		update_hud("Switch %s. Listen for a gate elsewhere." % ("on" if state[switch_node.flag_id] else "off"))
		return
	var boundary = grid.boundary_at(cell, target)
	if boundary != null and grid.geometry_open(cell, target):
		update_hud(boundary.interact(state))
	else:
		update_hud("Nothing to interact with here.")

func use_key() -> void:
	var boundary = grid.boundary_at(cell, cell + GRID.DIRS[facing])
	if boundary != null:
		update_hud(boundary.use_item("silver_key", state))
	else:
		update_hud("There is no lock here.")

func update_hud(message: String) -> void:
	hud.show_status(cell, HEADINGS[facing], state, message)
