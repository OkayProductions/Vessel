extends Node2D

func _ready():
	$Logo.play()
	await $Logo.animation_finished
	
	$LogoSound.play()
	await $LogoSound.finished
	if is_inside_tree():
			get_tree().change_scene_to_file("res://menu.tscn")
