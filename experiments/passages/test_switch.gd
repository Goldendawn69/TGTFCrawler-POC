extends Node3D
## A simple world flag switch, used only by this experiment.
@export var flag_id: String = "gate_switch"

func sync_visual(state: Dictionary) -> void:
	$Lever.rotation_degrees.x = -35.0 if bool(state.get(flag_id, false)) else 35.0
