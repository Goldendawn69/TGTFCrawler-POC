extends Node3D
## One boundary, independent of its appearance. The local -Z side is forward.
## This prototype uses the visual Panel child for things that open.

@export_enum("Walk", "Toggle", "Remote") var interaction: String = "Walk"
@export_enum("None", "Possess", "Use", "Flag") var access: String = "None"
@export var required_id: String = ""
@export var initially_open: bool = false
@export var one_way: bool = false

var opened: bool = false
var unlocked: bool = false

func _ready() -> void:
	reset_state()

func reset_state() -> void:
	opened = initially_open
	unlocked = access != "Use"
	sync_visual({})

func access_allowed(state: Dictionary) -> bool:
	match access:
		"None": return true
		"Possess": return bool(state.get(required_id, false))
		"Use": return unlocked
		"Flag": return bool(state.get(required_id, false))
	return false

func can_cross(forward: bool, state: Dictionary) -> bool:
	if one_way and not forward:
		return false
	if not access_allowed(state):
		return false
	match interaction:
		"Walk", "Remote": return true
		"Toggle": return opened
	return false

func blocked_message(forward: bool, state: Dictionary) -> String:
	if one_way and not forward:
		return "You cannot pass in this direction."
	if not access_allowed(state):
		match access:
			"Use": return "Locked. Use the required item (K)."
			"Flag": return "Something elsewhere controls this passage."
			"Possess": return "Something prevents you from passing."
	if interaction == "Toggle":
		return "Closed. Press Space to open."
	return "The passage is blocked."

func interact(state: Dictionary) -> String:
	if interaction != "Toggle":
		return "Nothing moves."
	if opened:
		opened = false
		sync_visual(state)
		return "Closed."
	if not access_allowed(state):
		return blocked_message(true, state)
	opened = true
	sync_visual(state)
	return "Opened."

func use_item(item_id: String, state: Dictionary) -> String:
	if access != "Use" or item_id != required_id:
		return "That item does not unlock this passage."
	if unlocked:
		return "Already unlocked."
	if not bool(state.get(item_id, false)):
		return "You do not have the required item."
	unlocked = true
	return "Unlocked! Press Space to open."

func sync_visual(state: Dictionary) -> void:
	var panel := get_node_or_null("Panel") as Node3D
	if panel == null:
		return
	match interaction:
		"Toggle": panel.visible = not opened
		"Remote": panel.visible = not access_allowed(state)
		_: panel.visible = true
