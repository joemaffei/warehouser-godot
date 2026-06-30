class_name Truck
extends AnimatableBody2D

signal truck_full

@export var capacity: int
@export var exit_offset: Vector2

var loaded_count: int = 0
var ready_to_load: bool = false

func _ready() -> void:
	$CargoArea.body_entered.connect(_on_cargo_area_entered)
	$LoadingArea.body_entered.connect(_on_loading_area_entered)
	$LoadingArea.body_exited.connect(_on_loading_area_exited)
	
func _on_cargo_area_entered(node: Node2D) -> void:
	print(name, get_stack()[0]["function"])
	if node is Box and ready_to_load:
		ready_to_load = false
		loaded_count += 1
		await node.sprite_tween.finished
		node.queue_free()
		if loaded_count == capacity:
			await _drive_away()
			truck_full.emit()
	
func _on_loading_area_entered(node: Node2D) -> void:
	print(name, get_stack()[0]["function"])
	if node is Box:
		ready_to_load = true
		
func _on_loading_area_exited(node: Node2D) -> void:
	print(name, get_stack()[0]["function"])
	if node is Box:
		ready_to_load = false

func _drive_away() -> void:
	print(name, get_stack()[0]["function"])
	var tween = create_tween()
	tween.tween_property(self, "position", position + exit_offset * 16, 1.0)\
		.set_ease(Tween.EASE_IN)\
		.set_trans(Tween.TRANS_QUAD)
	await tween.finished
