extends Node

# import pokemon enum
# take parameter from scene. so player can see which pokemon is there in the ball using pokemon_collectable_set
@export var pokemon: PokemonCollectableSet.Pokemon = PokemonCollectableSet.Pokemon.BULBASAUR


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
