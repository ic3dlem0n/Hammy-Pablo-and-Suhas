extends CharacterBody2D
class_name Player

@export var speed: float = TRACKER.speed
@export var acceleration: float = 0.15
@export var deceleration: float = 0.2
@export var fart_distance: float = 20.0

@onready var sound: AudioStreamPlayer = $"player/fart sound"
@onready var character: AnimatedSprite2D = $player
@onready var fart: Sprite2D = $FartNode/FartArea/Fart
@onready var area: Area2D = $FartNode/FartArea

var facing_right: bool = true

func _ready() -> void:
	speed = TRACKER.speed
	fart.visible = false
	area.monitoring = false
	area.body_entered.connect(_on_fart_area_body_entered)

func _physics_process(_delta: float) -> void:
	get_input()
	update_animations()
#records keyboard inputs when keys pressed
func get_input() -> void:
	if Input.is_action_pressed("d"):
		velocity.x = lerp(velocity.x, speed, acceleration)
		facing_right = true
	elif Input.is_action_pressed("a"):
		velocity.x = lerp(velocity.x, -speed, acceleration)
		facing_right = false
	else:
		velocity.x = lerp(velocity.x, 0.0, deceleration)

	if Input.is_action_pressed("s"):
		velocity.y = lerp(velocity.y, speed, acceleration)
	elif Input.is_action_pressed("w"):
		velocity.y = lerp(velocity.y, -speed, acceleration)
	else:
		velocity.y = lerp(velocity.y, 0.0, deceleration)

	if Input.is_action_just_pressed("attack") and not area.monitoring:
		do_fart()

	move_and_slide()
#updates player animations 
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
#fart positioning
func do_fart() -> void:
	var side := -1.0 if facing_right else 1.0
	area.global_position = global_position + Vector2(side * fart_distance, 0.0)
	fart.flip_h = not facing_right
	print("facing_right:", facing_right, " | side:", side, " | area_global_x:", area.global_position.x, " | flip_h:", fart.flip_h)

	fart.visible = true
	area.monitoring = true
	sound.play()
	await sound.finished
	await get_tree().create_timer(0.35).timeout
	fart.visible = false
	area.monitoring = false
#vaporize enemies
func _on_fart_area_body_entered(body: Node) -> void:
	if body.is_in_group("enemies"):
		body.queue_free()
