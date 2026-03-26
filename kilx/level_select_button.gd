extends Area2D

signal levelselect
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
		emit_signal("levelselect")
		backburner = true
		
		$"BG Seperation".show()
		$"Level Select Main".show()
		
		await $AnimatedSprite2D.animation_finished
		$AnimatedSprite2D.hide()


func _on_back_levelselectoff() -> void:
	$"BG Seperation".hide()
	$"Level Select Main".hide()
	backburner = false
