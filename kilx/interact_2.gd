extends Area2D

var activate := false
var inside := false
signal tbc

func _process(_delta):
	if activate:
		if Input.is_action_just_pressed("Interact") and inside:
			emit_signal("tbc")
			activate = false

func _on_tutorial_interact_2() -> void:
	activate = true

func _on_mouse_entered() -> void:
	inside = true

func _on_mouse_exited() -> void:
	inside = false
