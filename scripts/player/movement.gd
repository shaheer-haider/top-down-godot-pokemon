extends Node

const TILE_SIZE := 16
const MOVE_SPEED := 96.0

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
		var next_pos := body.position + dir * TILE_SIZE
		if not body.test_move(body.global_transform, dir * TILE_SIZE):
			target_pos = next_pos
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
