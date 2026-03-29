extends Node

@export var pokemon_id: int = 1
@export var pokemon_level: int = 1
@onready var player: Node = $"../../player"

var pokemon: Pokemon
var pokemon_data = null

func _on_ready() -> void:
	pokemon = Pokemon.new(pokemon_id, pokemon_level)
	pokemon_data = pokemon.get_data()

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		if not pokemon_data:
			print("invalid pokemon")
			return
		print("This is a pokeball with ", pokemon_data.name)
		player.set_current_interactable(self)

func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		player.clear_current_interactable(self)
