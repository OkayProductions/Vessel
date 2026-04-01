extends Node2D
func _ready():
	$"Victory 3".play()
	
	await $"Victory 3".animation_finished
	$Fadetoblack.show()
	$Fadetoblack.play()
	
	await $Fadetoblack.animation_finished
	
	$AnimatedSprite2D.show()
	$AnimatedSprite2D.play()
	await $AnimatedSprite2D.animation_finished
	if is_inside_tree():
		get_tree().change_scene_to_file("res://arena_4.tscn")
