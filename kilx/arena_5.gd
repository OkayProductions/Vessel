extends Node2D

signal lyxgo

func _ready():
	$AnimatedSprite2D.play()
	await $AnimatedSprite2D.animation_finished
	$AnimatedSprite2D.hide()
	$Transition.play()
	await $Transition.animation_finished
	$Transition.hide()
	$LyxLimp.show()
	emit_signal("lyxgo")
