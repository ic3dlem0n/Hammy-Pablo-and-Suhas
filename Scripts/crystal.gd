extends Node2D

@export var portal: Node2D

@onready var flash_rect: ColorRect = $CanvasLayer/PurpleFlashRect
@onready var crystal_area: Area2D = $crystalArea

var collected: bool = false

# deletes crystal from level and opens portal
func _on_crystal_area_body_entered(body: Node2D) -> void:
	if body is Player and not collected:
		collected = true
		crystal_area.hide()
		crystal_area.set_deferred("monitoring", false)
		if portal != null:
			portal.open_portal()
		await play_portal_flash()
		queue_free()
#plays the shader for the crystal when collected to turn on the portal
func play_portal_flash() -> void:
	flash_rect.material.set_shader_parameter("intensity", 0.5)
	var tween := create_tween()
	tween.tween_property(flash_rect.material, "shader_parameter/intensity", 0.0, 0.4)
	await tween.finished
