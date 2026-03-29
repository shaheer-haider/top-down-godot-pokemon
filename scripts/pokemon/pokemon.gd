class_name Pokemon

var data_id: int
var nickname: String
var level: int
var current_hp: int

func _init(p_id: int, p_level: int = 5):
	data_id = p_id
	level = p_level
	#current_hp = get_data().base_hp
	current_hp = 100

func get_data():
	if data_id:
		var pokemon_data = PokemonRegistry.new().get_value(data_id)
		return pokemon_data
	return null

func can_evolve() -> bool:
	return get_data().evolves_to_id != -1

func evolve():
	if can_evolve():
		data_id = get_data().evolves_to_id
