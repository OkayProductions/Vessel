extends Node2D

var songfinished := false
func _process(_delta):
	if songfinished:
		$Poison.play()
	else:
		pass
func _on_poison_finished() -> void:
	songfinished = true

signal start

func _ready():
	$Poison.play()
	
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

func _on_blackscreen_musicstop_1() -> void:
	songfinished = false
	$Poison.stop()
func _on_blackscreen_levri_3_musicstop_2() -> void:
	songfinished = false
	$Poison.stop()
