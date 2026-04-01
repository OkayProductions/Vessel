extends Node2D

func _ready():
	$AnimatedSprite2D2.play()
	await $AnimatedSprite2D2.animation_finished
	$AnimatedSprite2D2.hide()
	$NotA.stop()
	
	$WinceAndBreathing.play()
	$AnimatedSprite2D.play()
	await $AnimatedSprite2D.animation_finished
	$FadeToBlack.show()
	$FadeToBlack.play()
	await $FadeToBlack.animation_finished
	if is_inside_tree():
			get_tree().change_scene_to_file("res://credits.tscn")
