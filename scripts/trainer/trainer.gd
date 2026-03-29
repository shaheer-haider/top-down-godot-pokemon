extends Area2D

class_name Trainer

@export var trainer_id: int
var is_defeated := false
var data: TrainerData

var trainer_registry = {
	1: TrainerData.new(
		"Leaf",
		"Pokemon Trainer",
		[Pokemon.new(1, 2), Pokemon.new(4, 1)], # Bulbasaur, Charmander
		"I choose you!",
		"You win this time...",
		500,
        "leaf"
	),
	2: TrainerData.new(
		"Yellow",
		"Pokemon Trainer",
		[Pokemon.new(7, 1)], # Squirtle
		"I choose you!",
		"You win this time...",
		800,
        "yellow"
	)
}

func _ready():
	data = trainer_registry.get(trainer_id, null)
	if data:
		$animated_sprite.set_animation(data.animation_name)
		$interaction_zone.body_entered.connect(_on_body_entered)
		$interaction_zone.body_exited.connect(_on_body_exited)

func start_battle(player):
	print("Battle started with trainer: ", data.name)
	# send data.pokemon_team to battle system
	if not len(player.party.pokemons):
		print("You have no Pokemon. NOOB!")
		return

	print("Player Party:")
	for pokemon in player.party.pokemons:
		var pokemon_data = pokemon.get_data()
		print("- ", pokemon_data.name, " (Level ", pokemon.level, ")")

	print("Trainer Party:")
	for pokemon in data.party.pokemons:
		var pokemon_data = pokemon.get_data()
		print("- ", pokemon_data.name, " (Level ", pokemon.level, ")")

func on_battle_win():
	is_defeated = true
	print(data.defeat_dialogue)
	give_reward()

func give_reward():
	pass
	#player.money += data.reward_money


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		print("Trainer")
		body.set_current_interactable(self)

func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.clear_current_interactable(self)
