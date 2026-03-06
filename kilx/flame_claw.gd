extends Area2D

var inside := false
var myturn := true

signal waityourturn
signal youturn

func _ready():
	connect("mouse_entered", Callable(self, "_on_mouse_entered"))
	connect("mouse_exited", Callable(self, "_on_mouse_exited"))
	$FlameClawIdle.play()

func _on_mouse_entered():
	inside = true

func _on_mouse_exited():
	inside = false

func _process(_delta):
	if Input.is_action_just_pressed("Interact") and inside and myturn:
		if $"FlameClawInfo".visible:
			$FlameClawInfo.hide()
			emit_signal("youturn")
		else:
			$FlameClawInfo.show()
			emit_signal("waityourturn")
	else:
		pass

func _on_levri_waityourturn() -> void: 
	myturn = false
func _on_levri_youturn() -> void:
	myturn = true
func _on_lyx_waityourturn() -> void:
	myturn = false
func _on_lyx_youturn() -> void:
	myturn = true
