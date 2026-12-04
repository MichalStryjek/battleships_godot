class_name PlayerTheme
extends Resource

@export var theme_id: int
@export var style: int
@export var color: Color

func _init(ID: int, fstyle: int, col: Color):
	theme_id=ID
	style=fstyle
	color=col
