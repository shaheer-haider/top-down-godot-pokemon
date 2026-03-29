class_name PokemonData

const PokemonEnum = preload("res://scripts/enums/pokemon.gd")

var id: int
var name: String
var types: Array[PokemonEnum.PokemonType]
var evolves_to_id: int  # -1 means no evolution
var base_hp: int = 100

func _init(p_id: int, p_name: String, p_types: Array[PokemonEnum.PokemonType], p_evolves_to: int = -1, p_base_hp: int = 100):
	id = p_id
	name = p_name
	types = p_types
	evolves_to_id = p_evolves_to
	base_hp = p_base_hp
