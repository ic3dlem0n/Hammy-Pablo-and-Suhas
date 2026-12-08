extends CharacterBody2D

var speed = 40.0
var player_chase = false
var player: Player = null

func _ready() -> void:
	$AnimatedSprite2D.stop()
#flippin sprite to face player
func _physics_process(_delta: float) -> void:
	if player_chase and is_instance_valid(player):
		var direction = global_position.direction_to(player.global_position)
		velocity = direction * speed

		if direction.x < 0:
			$AnimatedSprite2D.flip_h = false
		elif direction.x > 0:
			$AnimatedSprite2D.flip_h = true
	else:
		velocity = Vector2.ZERO
#stopping when colided with player 
	move_and_slide()
#playing sprite when movement
	if get_real_velocity().length() > 0.1:
		$AnimatedSprite2D.play("default")
	else:
		$AnimatedSprite2D.stop()
#player chase 
func _on_detection_area_body_entered(body) -> void:
	if body is Player:
		player = body
		player_chase = true

func _on_detection_area_body_exited(body) -> void:
	if body == player:
		player = null
		player_chase = false
