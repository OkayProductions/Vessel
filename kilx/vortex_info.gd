extends Node2D

signal showvortexcard

func _process(_delta):
	if self.visible:
		emit_signal("showvortexcard")
	
	else:
		return
