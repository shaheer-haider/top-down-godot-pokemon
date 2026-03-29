extends Area2D

class_name Trainer

@export var trainer_id: int
var is_defeated := false
var data: TrainerData

var trainer_registry = {
	1: TrainerData.new(
		"Leaf",
		"Pokemon Trainer",
		[Pokemon.new(21, 2)],
		"I choose you!",
		"You win this time...",
		500,
        "leaf"
	),
	2: TrainerData.new(
		"Yellow",
		"Pokemon Trainer",
		[Pokemon.new(76, 1)],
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

func start_battle(player):
	print(data.battle_dialogue)
	# send data.pokemon_team to battle system

func on_battle_win():
	is_defeated = true
	print(data.defeat_dialogue)
	give_reward()

func give_reward():
	pass
	#player.money += data.reward_money
