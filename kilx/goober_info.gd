extends Node2D

signal showgoobercard

func _process(_delta):
	if self.visible:
		emit_signal("showgoobercard")
	
	else:
		return
