extends RefCounted
## Grid topology comes from the authored LevelBlock cells.
## Special boundaries sit halfway between two cells, rather than inside them.

const BLOCK = preload("res://addons/level_block/level_block_node.gd")
const PASSAGE = preload("res://experiments/passages/passage.gd")
const DIRS: Array[Vector2i] = [Vector2i(0,-1), Vector2i(1,0), Vector2i(0,1), Vector2i(-1,0)]
const FACES = ["north_face", "east_face", "south_face", "west_face"]

var cell_size: float = 2.0
var cells: Dictionary = {}
var boundaries: Dictionary = {}
var invalid_edges: Dictionary = {}

func grid_pos(p: Vector3) -> Vector2i:
	return Vector2i(roundi(p.x / cell_size), roundi(p.z / cell_size))

func edge_key(a: Vector2i, b: Vector2i) -> Vector4i:
	if a.x > b.x or (a.x == b.x and a.y > b.y):
		return Vector4i(b.x, b.y, a.x, a.y)
	return Vector4i(a.x, a.y, b.x, b.y)

func endpoints(node: Node3D) -> Array[Vector2i]:
	var offset := node.global_basis.z.normalized() * cell_size * 0.5
	return [grid_pos(node.global_position + offset), grid_pos(node.global_position - offset)]

func build(level: Node3D, passages: Node3D) -> void:
	cells.clear()
	boundaries.clear()
	invalid_edges.clear()
	for block in level.get_children():
		if block is BLOCK:
			var p := grid_pos(block.global_position)
			if cells.has(p):
				push_error("Duplicate grid cell: %s" % str(p))
			cells[p] = block
	for boundary in passages.get_children():
		if not boundary is PASSAGE:
			continue
		var pair := endpoints(boundary)
		var key := edge_key(pair[0], pair[1])
		if boundaries.has(key) or not geometry_open(pair[0], pair[1]):
			push_error("Invalid or duplicate passage: %s" % boundary.name)
			invalid_edges[key] = true
			continue
		boundaries[key] = boundary

func geometry_open(a: Vector2i, b: Vector2i) -> bool:
	if not cells.has(a) or not cells.has(b):
		return false
	var index := DIRS.find(b - a)
	if index < 0:
		return false
	return int(cells[a].get(FACES[index])) < 0 and int(cells[b].get(FACES[(index + 2) % 4])) < 0

func boundary_at(a: Vector2i, b: Vector2i):
	return boundaries.get(edge_key(a, b))

func forward_from(boundary: Node3D, origin: Vector2i) -> bool:
	return endpoints(boundary)[0] == origin

func blocked_reason(a: Vector2i, b: Vector2i, state: Dictionary) -> String:
	if not geometry_open(a, b) or invalid_edges.has(edge_key(a, b)):
		return "A solid wall blocks your way."
	var boundary = boundary_at(a, b)
	if boundary != null:
		var forward := forward_from(boundary, a)
		if not boundary.can_cross(forward, state):
			return boundary.blocked_message(forward, state)
	return ""
