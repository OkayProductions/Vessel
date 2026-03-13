extends Node2D

func _ready():
	$"Victory 1".play()
	
	await $"Victory 1".animation_finished
	$Fadetoblack.show()
	$Fadetoblack.play()
	
	await $Fadetoblack.animation_finished
	if is_inside_tree():
		get_tree().change_scene_to_file("res://arena_2.tscn")
