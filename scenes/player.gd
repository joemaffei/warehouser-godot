class_name Player
extends CharacterBody2D

signal player_moved
signal reset_requested

const tile_size: Vector2 = Vector2(16, 16)
var sprite_tween: Tween

@onready var ray_casts: Dictionary[String, RayCast2D] = {
	"up": $RayCastUp,
	"down": $RayCastDown,
	"left": $RayCastLeft,
	"right": $RayCastRight
}

var can_move = false
var direction: String = "down"
var pushing: bool = false

func _physics_process(_delta: float) -> void:
	if !can_move:
		return
	if !sprite_tween or !sprite_tween.is_running():
		var action = Global.direction_pressed()
		if action != "":
			direction = action
			_handle_move(Global.direction_to_vector[action], ray_casts[action])

		if Input.is_action_just_pressed("reset"):
			reset_requested.emit()

## Handles collision check before Player moves,[br]
## interacting with movable [Box] when detected.[br]
## [br]
## [param dir]: Target direction for Player movement as a [Vector2]. [br]
## [param raycast]: [RayCast2D] that will detect collision with walls and boxes.
func _handle_move(dir: Vector2, raycast: RayCast2D) -> void:
	if raycast.is_colliding():
		var collider = raycast.get_collider()
		if collider is Box:
			if collider.can_move(dir):
				pushing = true
				_move(dir)
				collider.push(dir)
		else:
			pushing = false
	else:
		pushing = false
		_move(dir)

## Moves Player to specified direction.
func _move(dir: Vector2) -> void:
	global_position += dir * tile_size
	$AnimatedSprite2D.global_position -= dir * tile_size # Don't move Sprite2d yet
	
	if sprite_tween:
		sprite_tween.kill()
	
	if pushing:
		$AnimatedSprite2D.play("push_" + direction)
	else:
		$AnimatedSprite2D.play("walk_" + direction)
		
	sprite_tween = create_tween()
	sprite_tween.set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	sprite_tween.tween_property(
		$AnimatedSprite2D,
		"global_position",
		global_position,
		Global.tween_duration
	)
	await sprite_tween.finished
	pushing = false
	if !Input.is_anything_pressed():
		$AnimatedSprite2D.play("idle_" + direction)
	player_moved.emit()
