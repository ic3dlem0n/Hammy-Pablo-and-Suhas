extends Node2D

@export_file("*.tscn") var next_level: String

@onready var portal: AnimatedSprite2D = $"portal area/portal sprite"
@onready var sound: AudioStreamPlayer2D = $"portal sound"

var is_open: bool = false

func _ready() -> void:
	portal.play("off")
#portal animates when opened
func open_portal() -> void:
	is_open = true
	portal.play("on")
	sound.play()
#entering next level when player touches portal
func _on_portal_area_body_entered(body: Node2D) -> void:
	if is_open and body is Player and next_level != "":
		get_tree().change_scene_to_file(next_level)
