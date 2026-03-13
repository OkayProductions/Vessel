extends Node2D

signal start

func _ready():
	$Versus.show()
	$Versus.play()
	await $Versus.animation_finished
	$Versus.hide()
	emit_signal("start")
