extends CharacterBody2D

@export var speed = 200
var wait := true

func _process(_delta):
	if wait:
		$Footsteps.stop()
		pass
	elif Input.is_action_pressed("Right"):
		velocity.x = speed
		move_and_slide()
		$AnimatedSprite2D.play("default")
		on_moving()
	else:
		$AnimatedSprite2D.play("idle")
		on_stopping()

var movinggone := false
var stoppinggone := false

func on_moving():
	if movinggone:
		stoppinggone = false
	else:
		$Footsteps.play()
		movinggone = true
func on_stopping():
	if stoppinggone:
		movinggone = false
	else:
		$Footsteps.stop()
		stoppinggone = true

func _on_arena_5_lyxgo() -> void:
	wait = false

func _on_floating_staff_lyxdone() -> void:
	wait = true
