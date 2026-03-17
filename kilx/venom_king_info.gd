extends Node2D

signal showvenomkingcard

func _process(_delta):
	if self.visible:
		emit_signal("showvenomkingcard")
	
	else:
		return
