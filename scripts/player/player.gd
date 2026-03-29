extends CharacterBody2D

@onready var movement: Node = $Movement

func _ready() -> void:
	movement.initialize(position)

func _physics_process(delta: float) -> void:
	movement.process(self, delta)
	move_and_slide()
