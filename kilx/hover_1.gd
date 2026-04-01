extends Area2D

var activate := false
signal hover1

func _on_tutorial_hover() -> void:
	activate = true

func _on_mouse_entered() -> void:
	if activate:
		emit_signal("hover1")
		$Traitbox.show()
		activate = false

func _on_mouse_exited() -> void:
	$Traitbox.hide()
