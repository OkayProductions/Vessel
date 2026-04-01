extends Area2D

var inside := false
var activate := false
signal hover2
signal interaction3

func _on_tutorial_hover() -> void:
	activate = true

func _on_mouse_entered() -> void:
	inside = true
	if activate:
		emit_signal("hover2")
		$Hitbox.show()
		activate = false

func _on_mouse_exited() -> void:
	$Hitbox.hide()
	inside = false

var activate2 := false

func _on_tutorial_interact_3() -> void:
	activate2 = true

func _process(_delta):
	if Input.is_action_pressed("Interact") and inside and activate2:
		emit_signal("interaction3")
		activate2 = false
