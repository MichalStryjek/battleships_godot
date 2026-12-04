extends Node

var player
var players : Dictionary = {}
var themes : Dictionary = {}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func initiate_players(number_of_opponents):
	for i in range(number_of_opponents+1):
		player=LocalPlayer.new(i,LocalPlayer.PlayerState.ALIVE,LocalPlayer.IsHuman.NO)
		players[player.player_id]=player
		
## Returns the player object from players dictionary based on int ID.		
func get_player(player_id: int) -> LocalPlayer:
	return players.get(player_id)
