extends Node

const TILE_SIZE := 16
const MOVE_SPEED := 96.0  # pixels per second

@onready var unwalkable_layer: TileMapLayer = $"../../TileMaps/TileMapLayer2"

var is_moving := false
var target_pos := Vector2.ZERO

func initialize(start_pos: Vector2) -> void:
	target_pos = start_pos

func process(body: CharacterBody2D, delta: float) -> void:
	if is_moving:
		_move_toward_target(body, delta)
	else:
		_read_input(body)

func _read_input(body: CharacterBody2D) -> void:
	var dir := Vector2.ZERO
	if Input.is_action_pressed("d"):
		dir = Vector2.RIGHT
	elif Input.is_action_pressed("a"):
		dir = Vector2.LEFT
	elif Input.is_action_pressed("s"):
		dir = Vector2.DOWN
	elif Input.is_action_pressed("w"):
		dir = Vector2.UP

	if dir != Vector2.ZERO:
		# if next tile is in unwalkable tilemaplayer, don't move
		var next_tile: Vector2i = unwalkable_layer.local_to_map(body.position + dir * TILE_SIZE)
		if unwalkable_layer.get_cell_source_id(next_tile) != -1:
			return
		target_pos = body.position + dir * TILE_SIZE
		# 10, 10 + -1, 0
		# 10, 10 + (-16, 0) = -6, 10
		is_moving = true

func _move_toward_target(body: CharacterBody2D, delta: float) -> void:
	var to_target := target_pos - body.position
	var step := MOVE_SPEED * delta

	if to_target.length() <= step:
		body.position = target_pos
		body.velocity = Vector2.ZERO
		is_moving = false
	else:
		body.velocity = to_target.normalized() * MOVE_SPEED
