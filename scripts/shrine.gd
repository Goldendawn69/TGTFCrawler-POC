extends Node3D

var activated := false

func _process(delta: float) -> void:
	$Crystal.rotate_y(delta * 0.7)

func activate() -> void:
	activated = true
	var material := $Crystal.material_override as StandardMaterial3D
	material.albedo_color = Color("79dfbf")
	material.emission = Color("57eac0")
	material.emission_energy_multiplier = 1.5
	$Glow.light_color = Color("73ffcf")
	$Glow.light_energy = 1.6
