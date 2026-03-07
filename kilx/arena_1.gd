extends Node2D

signal start

func _ready():
	emit_signal("start")
