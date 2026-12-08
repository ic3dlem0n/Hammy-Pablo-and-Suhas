
extends Node2D
#detects when touched by player
func _ready() -> void:
	$Area2D.body_entered.connect(_on_area_2d_body_entered)
#updates player speed and deletes self
func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is Player:
		TRACKER.speed = TRACKER.speed + 30
		body.speed = TRACKER.speed
		queue_free()
