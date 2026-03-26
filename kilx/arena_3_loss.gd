extends Node2D

func _ready():
	$Fadefromblack.play()
	
	await $Fadefromblack.animation_finished
	$Fadefromblack.hide()
	$DefeatLine3.play()
	
	await $DefeatLine3.finished
	$Fadetoblack.show()
	$Fadetoblack.play()
	
	await $Fadetoblack.animation_finished
	if is_inside_tree():
		get_tree().change_scene_to_file("res://arena_3.tscn")
