extends Node2D

signal showflameclawcard

func _process(_delta):
	if self.visible:
		emit_signal("showflameclawcard")
	
	else:
		return
