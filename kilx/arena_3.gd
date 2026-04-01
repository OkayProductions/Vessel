extends Node2D

signal start

func _ready():
	$Versus.show()
	$Versus.play()
	await $Versus.animation_finished
	$Versus.hide()
	$AnimatedSprite2D.play()
	await $AnimatedSprite2D.animation_finished
	$AnimatedSprite2D.hide()
	emit_signal("start")

func _on_lyx_lyxisdead() -> void:
	$LyxDeadHealthBar.show()
	$LyxDead.show()
	$LyxDead.play()
	await $LyxDead.animation_finished
	$LyxDead.play("LyxDead")
