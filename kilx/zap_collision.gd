extends Area2D

signal zapinside
signal zapoutside

func _ready():
	connect("mouse_entered", Callable(self, "_on_mouse_entered"))
	connect("mouse_exited", Callable(self, "_on_mouse_exited"))

func _on_mouse_entered():
	emit_signal("zapinside")

func _on_mouse_exited():
	emit_signal("zapoutside")
