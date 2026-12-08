extends Node2D

@export var portal: Node2D
#deletes crystal from level and opens portal
func _on_crystal_area_body_entered(body: Node2D) -> void:
	if body is Player:
		if portal != null:
			portal.open_portal()
		queue_free()
		
