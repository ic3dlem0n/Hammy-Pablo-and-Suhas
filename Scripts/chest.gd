extends Node2D

@export var crystal: Node2D

var is_opened: bool = false
var in_range: bool = false

@onready var sound : AudioStreamPlayer = $"chest sound"
@onready var chest: AnimatedSprite2D = $chest

func _ready() -> void:
	print("Chest ready. Assigned crystal: ", crystal)
	if crystal != null:
		crystal.visible = false
		crystal.get_node("crystalArea").monitoring = false
		print("Crystal hidden at start")
	else:
		print("WARNING: crystal slot is empty!")

func _physics_process(_delta: float) -> void:
	if in_range and not is_opened and Input.is_action_just_pressed("open"):
		print("Open key pressed in range!")
		open_chest()
#opens the chest 
func open_chest() -> void:
	is_opened = true
	sound.play()
	await sound.finished
	chest.play("open")
	print("Chest Opened")

	if crystal != null:
		crystal.visible = true
		crystal.get_node("crystalArea").monitoring = true
		print("Crystal shown! visible = ", crystal.visible)
	else:
		print("WARNING: Cannot show crystal because crystal is null!")
#when the chest detectsd if this is the person or not.
func _on_chest_area_body_entered(body: Node2D) -> void:
	print("Body entered chest area: ", body.name)
	if body is Player:
		in_range = true
		print("Player is in range!")

func _on_chest_area_body_exited(body: Node2D) -> void:
	if body is Player:
		in_range = false
		print("Player left range")
