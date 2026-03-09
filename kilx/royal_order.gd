extends Area2D

var inside := false
var info := false
var shown := false
var turn := true
var firstuse := true

signal royalorder

func _ready():
	connect("mouse_entered", Callable(self, "_on_mouse_entered"))
	connect("mouse_exited", Callable(self, "_on_mouse_exited"))

func _on_mouse_entered():
	inside = true

func _on_mouse_exited():
	inside = false

func _on_levri_info_showlevricard() -> void:
	shown = true

func _process(_delta):
	if inside and shown:
		$Sprite2D.show()
	else:
		$Sprite2D.hide()
	
	if Input.is_action_just_pressed("Interact") and inside and shown and turn and firstuse:
		emit_signal("royalorder")
		firstuse = false


func _on_turns_lyx_turn() -> void:
	turn = false

func _on_turns_levri_turn() -> void:
	turn = true

func _on_turns_flame_claw_turn() -> void:
	turn = false
