extends Node2D

func _ready():
	$Fadefromblack.play()
	
	await $Fadefromblack.animation_finished
	$Fadefromblack.hide()
	$DefeatLine2.play()
	
	await $DefeatLine2.finished
	$Fadetoblack.show()
	$Fadetoblack.play()
	
	await $Fadetoblack.animation_finished
	if is_inside_tree():
		get_tree().change_scene_to_file("res://arena_2.tscn")
