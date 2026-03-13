extends Area2D

var inside := false

signal LevriPFP

func _ready():
	connect("mouse_entered", Callable(self, "_on_mouse_entered"))
	connect("mouse_exited", Callable(self, "_on_mouse_exited"))

func _on_mouse_entered():
	if self.visible:
		inside = true
	else:
		pass

func _on_mouse_exited():
	inside = false

func _process(_delta):
	if Input.is_action_just_pressed("Interact") and inside:
		emit_signal("LevriPFP")
		$"LevriIdle/Red Flash".show()
		$"LevriIdle/Red Flash".play()
		await $"LevriIdle/Red Flash".animation_finished
		$"LevriIdle/Red Flash".hide()
