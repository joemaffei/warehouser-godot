class_name Level
extends Node2D

signal level_completed
signal level_reset_requested

@export var player: Player

var _trucks: Array[Truck] = []
var _full_trucks: int = 0

func _ready() -> void:
	print("[Level]: signal connected.")
	if player != null:
		player.reset_requested.connect(_on_reset_requested)
		for child in get_children():
			if child is Truck:
				_trucks.append(child)
				child.truck_full.connect(_on_truck_full)

func init_player():
	if player != null:
		player.can_move = true

func _on_truck_full() -> void:
	_full_trucks += 1
	if _full_trucks >= _trucks.size():
		if player != null:
			player.can_move = false
		level_completed.emit()

func _on_reset_requested() -> void:
	print("[Level]: Reset requested...")
	level_reset_requested.emit()
