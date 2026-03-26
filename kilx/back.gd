extends Area2D

var inside := false
var shown := false
signal levelselectoff

func _on_button_levelselect() -> void:
	self.show()
	shown = true
	emit_signal("levelselectoff")

func _on_mouse_entered() -> void:
	inside = true

func _on_mouse_exited() -> void:
	inside = false

func _process(_delta):
	if Input.is_action_just_pressed("Interact") and inside and shown:
		emit_signal("levelselectoff")
		self.hide()
