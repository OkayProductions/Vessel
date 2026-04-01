extends Area2D

var activate := false
signal hover3

func _on_tutorial_hover() -> void:
	activate = true

func _on_mouse_entered() -> void:
	if activate:
		emit_signal("hover3")
		$Hit2box.show()
		activate = false

func _on_mouse_exited() -> void:
	$Hit2box.hide()
