extends Area2D

var inside := false

signal next

func _ready():
	connect("mouse_entered", Callable(self, "_on_mouse_entered"))
	connect("mouse_exited", Callable(self, "_on_mouse_exited"))

func _on_mouse_entered():
	inside = true

func _on_mouse_exited():
	inside = false

func _process(_delta):
	if Input.is_action_just_pressed("Interact") and inside:
		$"Right Press".show()
		$Timer.start()
		emit_signal("next")

func _on_timer_timeout():
	$"Right Press".hide()
