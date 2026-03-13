extends Node2D

signal showlevricard

func _process(_delta):
	if self.visible:
		emit_signal("showlevricard")
	
	else:
		return
