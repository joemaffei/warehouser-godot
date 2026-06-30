extends Node

var levels = [
	"res://levels/welcome.tscn",
	"res://levels/level_1.tscn",
	"res://levels/level_2.tscn",
	"res://levels/thanks.tscn",
]

var current_level := 0

var tween_duration := .25

func action_pressed() -> String:
	if Input.is_action_pressed("up"): return "up"
	if Input.is_action_pressed("down"): return "down"
	if Input.is_action_pressed("left"): return "left"
	if Input.is_action_pressed("right"): return "right"
	return ""

func direction_pressed() -> String:
	var action = action_pressed()
	if action == "up": return "up"
	if action == "down": return "down"
	if action == "left": return "left"
	if action == "right": return "right"
	return ""

var direction_to_vector: Dictionary[String, Vector2] = {
	"up": Vector2(0, -1),
	"down": Vector2(0, 1),
	"left": Vector2(-1, 0),
	"right": Vector2(1, 0)
}
