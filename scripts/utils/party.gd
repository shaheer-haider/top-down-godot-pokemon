class_name Party

var pokemons: Array = []
var active_pokemon_index: int = 0
var max_party_size: int = 6

func add_pokemon(pokemon: Pokemon) -> bool:
	if pokemons.size() < max_party_size:
		pokemons.append(pokemon)
		if pokemons.size() == 1:
			active_pokemon_index = 0
		return true
	print("Party is full! Cannot add more Pokemon.")
	return false

func remove_pokemon(index: int) -> bool:
	if index >= 0 and index < pokemons.size():
		pokemons.remove_at(index)
		if active_pokemon_index >= pokemons.size():
			active_pokemon_index = pokemons.size() - 1
		return true
	print("Invalid index! Cannot remove Pokemon.")
	return false

func get_active_pokemon() -> Pokemon:
	if pokemons.size() > 0:
		return pokemons[active_pokemon_index]
	return null

func set_party(pokemons: Array[Pokemon]):
	self.pokemons = pokemons
