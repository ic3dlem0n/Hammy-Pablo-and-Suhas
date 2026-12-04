extends Node2D 

@onready var portal : AnimatedSprite2D = $"portal area/portal sprite"
func open_portal():
	portal.play("on")
