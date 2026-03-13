extends Node2D
func _ready():
	$"Victory 3".play()
	
	await $"Victory 3".animation_finished
	$Fadetoblack.show()
	$Fadetoblack.play()
