class_name Box
extends AnimatableBody2D

signal tween_finished

const tile_size: Vector2 = Vector2(16, 16)
var sprite_tween: Tween
var moving = false
var loaded = false

@onready var rays: Dictionary[Vector2, RayCast2D] = {
	Vector2(0, -1): $RayCastUp,
	Vector2(0, 1): $RayCastDown,
	Vector2(-1, 0): $RayCastLeft,
	Vector2(1, 0): $RayCastRight
}

func can_move(dir: Vector2) -> bool:
	print(name, " ", get_stack()[0]["function"], " ", dir)
	var ray = rays[dir]
	if not ray.is_colliding(): return true
	var collider = ray.get_collider()
	if collider is Truck:
		return collider.ready_to_load
	return false

func push(dir: Vector2) -> void:
	moving = true
	global_position += dir * tile_size
	$Sprite2D.global_position -= dir * tile_size # Don't move Sprite2d yet
	
	if sprite_tween:
		sprite_tween.kill()
		
	sprite_tween = create_tween()
	sprite_tween.set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	sprite_tween.tween_property($Sprite2D, "global_position", global_position, Global.tween_duration)
	await sprite_tween.finished	
	moving = false
	tween_finished.emit()
