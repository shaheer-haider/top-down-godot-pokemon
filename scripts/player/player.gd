extends CharacterBody2D

@onready var movement: Node = $Movement
var party = Party.new()
var player_party_db = {}
var current_interactable = null

func _ready() -> void:
	movement.initialize(position)

func _physics_process(delta: float) -> void:
	movement.process(self, delta)
	move_and_slide()

func add_pokemon_to_party(pokemon_id: int, level: int = 5) -> void:
	var new_pokemon = Pokemon.new(pokemon_id, level)
	if party.add_pokemon(new_pokemon):
		print("Added ", new_pokemon.get_data().name, " to party!")
	else:
		print("Failed to add Pokemon to party.")
		return
	print("Current party size: ", party.pokemons.size())

func set_current_interactable(obj):
	current_interactable = obj

func clear_current_interactable(obj):
	if current_interactable == obj:
		current_interactable = null

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("interact"):
		if current_interactable.is_in_group("pokeball"):
			add_pokemon_to_party(current_interactable.pokemon_id, current_interactable.pokemon_level)
			if current_interactable.get_parent().has_meta("is_pokeball_collectable_set") and current_interactable.get_parent().get_meta("is_pokeball_collectable_set"):
				current_interactable.get_parent().queue_free()
	elif Input.is_action_just_pressed("f"):
		if current_interactable != null and current_interactable.is_in_group("trainer"):
			current_interactable.start_battle(self)
	elif Input.is_action_just_pressed("p"):
		summarize_party()

func summarize_party():
	print("Player's Party:")
	for pokemon in party.pokemons:
		var data = pokemon.get_data()
		print("- ", data.name, " (Level ", pokemon.level, ")")
	print("Active Pokemon: ", party.get_active_pokemon().get_data().name)
