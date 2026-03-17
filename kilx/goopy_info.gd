extends Node2D

signal showgoopycard

func _process(_delta):
	if self.visible:
		emit_signal("showgoopycard")
	
	else:
		return
