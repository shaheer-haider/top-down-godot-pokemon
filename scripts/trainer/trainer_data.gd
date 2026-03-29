class_name TrainerData

var name: String
var trainer_class: String
var party: Party
var battle_dialogue: String
var defeat_dialogue: String
var reward_money: int
var animation_name: String

func _init(
		name: String,
		trainer_class: String,
		pokemon_team: Array[Pokemon],
		battle_dialogue: String,
		defeat_dialogue: String,
		reward_money: int,
		animation_name: String
	):
	self.name = name
	self.trainer_class = trainer_class
	self.party = Party.new()
	for pokemon_resource in pokemon_team:
		self.party.add_pokemon(pokemon_resource)
	self.battle_dialogue = battle_dialogue
	self.defeat_dialogue = defeat_dialogue
	self.reward_money = reward_money
	self.animation_name = animation_name
