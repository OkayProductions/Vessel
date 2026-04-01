extends Area2D

var inside := false

func _on_mouse_entered() -> void:
	inside = true

func _on_mouse_exited() -> void:
	inside = false

func _process(_delta):
	if inside and visible and Input.is_action_pressed("Interact"):
		if is_inside_tree():
				get_tree().change_scene_to_file("res://arena_1.tscn")
