extends CharacterBody2D
class_name Player

@export var speed: float = 120.0
@export var acceleration: float = 0.15
@export var deceleration: float = 0.2

@onready var character: AnimatedSprite2D = $player
@onready var fart: Sprite2D = $FartNode/FartArea/Fart
@onready var area: Area2D = $FartNode/FartArea

var facing_right: bool = true

func _ready() -> void:
	fart.visible = false
	area.monitoring = false
	area.body_entered.connect(_on_fart_area_body_entered)

func _physics_process(_delta: float) -> void:
	get_input()
	update_animations()

func get_input() -> void:
	if Input.is_action_pressed("d"):
		velocity.x = lerp(velocity.x, speed, acceleration)
		facing_right = true
		$FartNode.scale.x = 1
	elif Input.is_action_pressed("a"):
		velocity.x = lerp(velocity.x, -speed, acceleration)
		facing_right = false
		$FartNode.scale.x = -1
	else:
		velocity.x = lerp(velocity.x, 0.0, deceleration)

	if Input.is_action_pressed("s"):
		velocity.y = lerp(velocity.y, speed, acceleration)
	elif Input.is_action_pressed("w"):
		velocity.y = lerp(velocity.y, -speed, acceleration)
	else:
		velocity.y = lerp(velocity.y, 0.0, deceleration)

	if Input.is_action_just_pressed("attack") and not area.monitoring and abs(velocity.x) >= abs(velocity.y):
		do_fart()

	move_and_slide()

func update_animations() -> void:
	if velocity.length() < 5.0:
		character.stop()
		character.frame = 0
		return

	if abs(velocity.x) > abs(velocity.y):
		character.flip_h = not facing_right
		character.play("walk_cycle")
	else:
		character.flip_h = false
		if velocity.y < 0:
			character.play("top_cycle")
		else:
			character.play("bottom_cycle")

func do_fart() -> void:
	fart.visible = true
	area.monitoring = true
	await get_tree().create_timer(0.35).timeout
	fart.visible = false
	area.monitoring = false

func _on_fart_area_body_entered(body: Node) -> void:
	if body.is_in_group("enemies") and body.has_method("take_damage"):
		body.take_damage(1)
