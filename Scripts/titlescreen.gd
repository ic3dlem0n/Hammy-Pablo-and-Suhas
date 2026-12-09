extends Node2D

@onready var sound: AudioStreamPlayer2D = $"background music"
#plays background music
func _ready() -> void:
	sound.play()
#once play is pressed it goes to level 1 
func _on_play_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/LEVEL_1.tscn")

	
	

#once quit is pressed it quit and quits the game

func _on_quit_pressed() -> void:
	get_tree().quit()
