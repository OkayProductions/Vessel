extends Area2D

var inside := false
var info := false
var shown := false

func _ready():
	connect("mouse_entered", Callable(self, "_on_mouse_entered"))
	connect("mouse_exited", Callable(self, "_on_mouse_exited"))

func _on_mouse_entered():
	inside = true

func _on_mouse_exited():
	inside = false

func _on_flame_claw_info_showflameclawcard() -> void:
	shown = true

func _process(_delta):
	if inside and shown:
		$Sprite2D.show()
		$Sprite2D2.show()
	else:
		$Sprite2D.hide()
		$Sprite2D2.hide()
