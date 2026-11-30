extends SceneTree
## Run from repo root: godot --headless --path . -s tests/test_passages.gd
const PASSAGE = preload("res://experiments/passages/passage.gd")
const GRID = preload("res://experiments/passages/grid.gd")
var failures: int = 0
var checks: int = 0

func check(condition: bool, description: String) -> void:
	checks += 1
	if not condition:
		failures += 1
		printerr("FAIL: " + description)

func _initialize() -> void:
	call_deferred("run")

func run() -> void:
	var p = PASSAGE.new()
	var state := {"silver_key": false, "moon_ring": false, "gate_switch": false}
	p.reset_state()
	check(p.can_cross(true, state), "open passage")
	check(p.can_cross(false, state), "open passage both directions")
	p.interaction = "Toggle"
	p.reset_state()
	check(not p.can_cross(true, state), "closed door")
	p.interact(state)
	check(p.can_cross(true, state), "open door")
	p.interact(state)
	check(not p.can_cross(true, state), "reclosed door")
	p.access = "Use"
	p.required_id = "silver_key"
	p.reset_state()
	p.use_item("silver_key", state)
	check(not p.unlocked, "missing key")
	state["silver_key"] = true
	p.use_item("wrong_key", state)
	check(not p.unlocked, "wrong key")
	p.use_item("silver_key", state)
	check(p.unlocked and not p.can_cross(true, state), "unlock distinct from open")
	p.interact(state)
	state["silver_key"] = false
	check(p.can_cross(true, state), "unlock persists after key removed")
	p.interaction = "Walk"
	p.access = "Possess"
	p.required_id = "moon_ring"
	p.reset_state()
	check(not p.can_cross(true, state), "conditional illusion denies without item")
	state["moon_ring"] = true
	check(p.can_cross(true, state), "conditional illusion allows with item")
	state["moon_ring"] = false
	check(not p.can_cross(true, state), "conditional illusion rechecks item")
	p.interaction = "Remote"
	p.access = "Flag"
	p.required_id = "gate_switch"
	p.reset_state()
	check(not p.can_cross(true, state), "gate blocked")
	state["gate_switch"] = true
	check(p.can_cross(true, state), "gate opened remotely")
	state["gate_switch"] = false
	check(not p.can_cross(true, state), "gate closed remotely")
	p.interaction = "Walk"
	p.access = "None"
	p.one_way = true
	p.reset_state()
	check(p.can_cross(true, state), "one-way forward")
	check(not p.can_cross(false, state), "one-way return denied")
	p.free()
	var grid = GRID.new()
	check(grid.edge_key(Vector2i(1, 2), Vector2i(1, 3)) == grid.edge_key(Vector2i(1, 3), Vector2i(1, 2)), "canonical boundary key")
	check(not grid.geometry_open(Vector2i.ZERO, Vector2i.UP), "missing cells blocked")
	var playground = load("res://experiments/passages/playground.tscn").instantiate()
	root.add_child(playground)
	check(playground.grid.cells.size() == 18, "18 authored cells registered")
	check(playground.grid.boundaries.size() == 9, "9 authored boundaries registered")
	check(playground.grid.invalid_edges.is_empty(), "no invalid authored edges")
	check(playground.grid.blocked_reason(Vector2i(0,0), Vector2i(1,0), state).is_empty(), "main corridor open")
	check(not playground.grid.blocked_reason(Vector2i(0,-1), Vector2i(1,-1), state).is_empty(), "solid bay side wall")
	check(not playground.grid.blocked_reason(Vector2i(7,0), Vector2i(7,-1), state).is_empty(), "ring bay blocks without ring")
	state["moon_ring"] = true
	check(playground.grid.blocked_reason(Vector2i(7,0), Vector2i(7,-1), state).is_empty(), "ring bay allows with ring")
	playground.free()
	print("Passage checks: %d; failures: %d" % [checks, failures])
	quit(1 if failures else 0)
