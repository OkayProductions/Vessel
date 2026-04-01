extends Area2D

var inside := false

func _on_mouse_entered():
	$Sprite2D.show()
	inside = true

func _on_mouse_exited():
	$Sprite2D.hide()
	inside = false

func _process(_delta):
	if Input.is_action_just_pressed("Interact") and inside:
		$AnimatedSprite2D.show()
		$AnimatedSprite2D.play()
		await $AnimatedSprite2D.animation_finished
		$FadeToBlack.show()
		$FadeToBlack.play()
		await $FadeToBlack.animation_finished
		if is_inside_tree():
			get_tree().change_scene_to_file("res://Character_Select.tscn")
