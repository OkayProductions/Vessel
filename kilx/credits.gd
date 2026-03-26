extends Area2D

var inside := false
var backburner := false

func _on_mouse_entered():
	if backburner:
		pass
	else:
		$Sprite2D.show()
		inside = true

func _on_mouse_exited():
	if backburner:
		pass
	else:
		$Sprite2D.hide()
		inside = false

func _process(_delta):
	if Input.is_action_just_pressed("Interact") and inside:
		$AnimatedSprite2D.show()
		$AnimatedSprite2D.play()
		await $AnimatedSprite2D.animation_finished

func _on_button_levelselect() -> void:
	backburner = true
func _on_back_levelselectoff() -> void:
	backburner = false
