extends Node2D

signal lyxgo

func _ready():
	$AnimatedSprite2D.play()
	await $AnimatedSprite2D.animation_finished
	$AnimatedSprite2D.hide()
	$Transition.play()
	await $Transition.animation_finished
	$Transition.hide()
	$LyxLimp.show()
	emit_signal("lyxgo")

var frame := 0

func _on_transition_frame_changed() -> void:
	print(frame)
	frame += 1
	if frame == 6:
		$NotAgain.show()
	else:
		$NotAgain.hide()
