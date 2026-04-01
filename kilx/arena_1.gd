extends Node2D

signal start

func _ready():
	$Versus.show()
	$Versus.play()
	await $Versus.animation_finished
	$Versus.hide()
	$Phrases.play("start")
	await $Phrases.animation_finished
	$Phrases.hide()
	emit_signal("start")

func _on_lyx_lyxdead() -> void:
	$LyxDeadHealthBar.show()
	$LyxDead.show()
	$LyxDead.play()
	await $LyxDead.animation_finished
	$LyxDead.play("LyxDead")
