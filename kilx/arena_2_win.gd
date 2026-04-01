extends Node2D

func _ready():
	$"Victory 2".play()
	
	await $"Victory 2".animation_finished
	$Fadetoblack.show()
	$Fadetoblack.play()
	
	await $Fadetoblack.animation_finished
	
	$AnimatedSprite2D.show()
	$AnimatedSprite2D.play()
	await $AnimatedSprite2D.animation_finished
	$AnimatedSprite2D.hide()
	
	$Upgrade.show()
	$Timer.start()


func _on_timer_timeout() -> void:
	$Fadetoblack2.show()
	$Fadetoblack2.play()
	await $Fadetoblack2.animation_finished
	
	if is_inside_tree():
		get_tree().change_scene_to_file("res://arena_3.tscn")
