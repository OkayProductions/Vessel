extends Node2D

func _ready():
	$AnimatedSprite2D.play()
	await $AnimatedSprite2D.animation_finished
	$FadeToBlack.show()
	$FadeToBlack.play()
