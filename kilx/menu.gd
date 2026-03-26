extends Node2D

func _ready():
	$Logo.show()
	$Logo.play()
	await $Logo.animation_finished
	$LogoSound.play()
	await $LogoSound.finished
	$Logo.hide()
	$Weighed.play()
