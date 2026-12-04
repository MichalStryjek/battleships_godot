class_name LocalPlayer
extends Node

var player_id : int
var assigned_board
var pieces_set
var state : PlayerState
var is_human : IsHuman
var player_theme : PlayerTheme
enum PlayerState{
	
ALIVE,
DEFEATED	

}

enum IsHuman{
	
	NO,
	YES
	
}

func _init(fID : int, fstate :PlayerState,fis_human : IsHuman):
	player_id=fID
	state=fstate
	is_human=fis_human		
