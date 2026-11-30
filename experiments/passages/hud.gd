extends CanvasLayer
signal item_changed(id: String, value: bool)
signal restart_requested

@onready var key_box: CheckBox = $Root/Panel/Rows/Items/Key
@onready var ring_box: CheckBox = $Root/Panel/Rows/Items/Ring

func _ready() -> void:
	key_box.toggled.connect(func(value: bool): item_changed.emit("silver_key", value))
	ring_box.toggled.connect(func(value: bool): item_changed.emit("moon_ring", value))
	$Root/Panel/Rows/Items/Reset.pressed.connect(func(): restart_requested.emit())

func show_status(cell: Vector2i, heading: String, state: Dictionary, message: String) -> void:
	$Root/Header/Rows/Position.text = "Bay %d  |  %s  |  Grid %d,%d  |  Switch %s" % [cell.x + 1, heading, cell.x, cell.y, "ON" if state.get("gate_switch", false) else "OFF"]
	$Root/Panel/Rows/Status.text = message
	key_box.set_pressed_no_signal(bool(state.get("silver_key", false)))
	ring_box.set_pressed_no_signal(bool(state.get("moon_ring", false)))
