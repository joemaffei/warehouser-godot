class_name Welcome
extends Level

func _input(event):
	if event is InputEventKey:
		if event.pressed:
			level_completed.emit()
