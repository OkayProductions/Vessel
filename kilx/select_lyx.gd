extends Area2D

var inside := false

signal LyxPFP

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
		emit_signal("LyxPFP")
		$"LyxIdle/Blue Flash".show()
		$"LyxIdle/Blue Flash".play()
		await $"LyxIdle/Blue Flash".animation_finished
		$"LyxIdle/Blue Flash".hide()
