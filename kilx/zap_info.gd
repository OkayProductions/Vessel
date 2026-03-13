extends Node2D

signal showzapcard

func _process(_delta):
	if self.visible:
		emit_signal("showzapcard")
	
	else:
		return
