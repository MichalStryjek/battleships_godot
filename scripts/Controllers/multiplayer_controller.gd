extends Node

var setup_controller

var online_players : Dictionary = {}
var remote_IDs : Array = []
var remote_styles : Array = []
var remote_themes : Array = [PlayerTheme]
var remote_colors : Array[Color] = []
var color_palette: Array = ["TOMATO", "PLUM", "PEACH_PUFF", "NAVY_BLUE", "LIME_GREEN", "LIME"] 
var theme : PlayerTheme
var number_of_players : int
func setup(v_setup_controller):
	setup_controller = v_setup_controller


## Mock function for development purposes. It "generates" remote IDs. Pairs them to a local ID. Assigns themes to each remote ID and passes them to the server. 
## After that each client assigns the themes to local IDs and therefore knows how to localy display each player.
func mock_online_connection():
	
	number_of_players = 1+3
	# Mock connecting to 3 other players
	print("Connecting players: dev mode, no connection")

	print("Generating IDs")
	## Declare a starting ID for the online Host
	var HostID = randi_range(10,90)+100
	## Assign mock values for other players
	for i in range(number_of_players):
		## Generating themes for players, also containing remote ID as the theme ID. Just for simplicity.
		var remote_id = HostID+100*i
		var style = setup_controller.styles.dev
		var color = color_palette[i]
		theme = PlayerTheme.new(remote_id,style,color)
		## The final list for online players
		online_players[remote_id]=theme
	print("Assigning remote ID to each player")
	
	## Eventually each player will have their own remote ID to verify game state with server and own set of local IDs for local display of the game.
	## Each remote ID can be retrieved based on players own remote ID and looked up local ID
	pass


func translate_ID(Sender_Remote_ID:int, Translated_Local_ID:int):
	pass
