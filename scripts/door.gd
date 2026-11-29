extends Node3D

var opened := false

func open() -> Tween:
	opened = true
	var motion := create_tween().set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN_OUT)
	motion.tween_property($Frame/Panel, "position:y", 2.1, 0.65)
	return motion
