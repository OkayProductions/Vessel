extends Node2D

signal start

func _ready():
	$LyxIdle.play()
	$LevriIdle.play()
	
	$Versus.show()
	$Versus.play()
	await $Versus.animation_finished
	$Versus.hide()
	emit_signal("start")
	
	$Timer.start()

func _on_timer_timeout() -> void:
	$REDACTEDTurn.show()
	$REDACTEDTurn.play()
	await $REDACTEDTurn.animation_finished
	$REDACTEDTurn.hide()
	
	$LyxIdle.hide()
	$LyxScaredIdle.show()
	$LyxScaredIdle.play()
	$Timer2.start()
	await $LyxScaredIdle.animation_finished
	$LyxScaredIdle.play("idle")

func _on_timer_2_timeout() -> void:
	$"The Claw o0o".show()
	$"The Claw o0o".play("default")
	
	await $"The Claw o0o".animation_finished
	$"The Claw o0o".play("part 2")
	$VwoopBrmm.play()
	
	
	await $"The Claw o0o".animation_finished
	$Blackscreen.show()
	$Timer4.start()

func _on_timer_4_timeout() -> void:
	$SpecialMoveUnlocked.show()
	$SpecialMoveUnlocked.play()
	
	await $SpecialMoveUnlocked.animation_finished
	$SpecialMoveUnlocked.hide()
	$Timer3.start()

func _on_timer_3_timeout() -> void:
	$Blackscreen/Levri/LevriFlash.play()
	
	await $Blackscreen/Levri/LevriFlash.animation_finished
	$Blackscreen/Lyx/LyxFlash.play()
	
	await $Blackscreen/Lyx/LyxFlash.animation_finished
	$Blackscreen/Levri/LevriFlash.play("fadeout")
	
	await $Blackscreen/Levri/LevriFlash.animation_finished
	$Blackscreen/Lyx/LyxFlash.play("fadeout")
	
	await $Blackscreen/Lyx/LyxFlash.animation_finished
	if is_inside_tree():
		get_tree().change_scene_to_file("res://arena_5.tscn")
