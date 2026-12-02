extends Node2D

var is_opened: bool = false
var in_range: bool = false
var player: Player = null

@onready var chest: AnimatedSprite2D = $chest

func _physics_process(_delta: float) -> void:
	print("test # 1")
	check_opened()

func check_opened() -> void:
	print("test # 2")
	if in_range and not is_opened and Input.is_action_just_pressed("open"):
		open_chest()

func open_chest() -> void:
	is_opened = true
	chest.play("open")
	print("Chest Opened")
	await get_tree().create_timer(0.35).timeout
	chest.play("close")
	is_opened = false

func _on_chest_area_body_entered(body: Node2D) -> void:
	if body is Player:
		in_range = true
		player = body

func _on_chest_area_body_exited(body: Node2D) -> void:
	if body is Player:
		in_range = false
		player = null
