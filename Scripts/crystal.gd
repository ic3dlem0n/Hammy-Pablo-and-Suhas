extends Node2D

@export var portal: Node2D

func _on_crystal_area_body_entered(body: Node2D) -> void:
	if body is Player:
		if portal != null:
			portal.open_portal()
		queue_free()
		
