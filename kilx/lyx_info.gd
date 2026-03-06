extends Node2D

signal showlyxcard

func _process(_delta):
	if self.visible:
		emit_signal("showlyxcard")
	
	else:
		return
