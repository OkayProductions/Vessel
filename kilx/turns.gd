extends Node2D

signal lyx
signal levri
signal flameclaw

signal LyxTurn
signal LevriTurn
signal FlameClawTurn

func _on_arena_1_start() -> void:
	emit_signal("lyx")

func _on_lyx() -> void:
	$LyxTurn.show()
	$LyxTurn.play()
	
	await $LyxTurn.animation_finished
	emit_signal("LyxTurn")
	$LyxTurn.hide()

func _on_levri() -> void:
	$LevriTurn.show()
	$LevriTurn.play()
	
	await $LevriTurn.animation_finished
	emit_signal("LevriTurn")
	$LevriTurn.hide()

func _on_flameclaw() -> void:
	$FlameClawTurn.show()
	$FlameClawTurn.play()
	
	await $FlameClawTurn.animation_finished
	emit_signal("FlameClawTurn")
	$FlameClawTurn.hide()


func _on_lyx_lyxturnover() -> void:
	$"Turn hesitate".start()
	await $"Turn hesitate".timeout
	emit_signal("levri")

func _on_levri_levriturnover() -> void:
	$"Turn hesitate".start()
	await $"Turn hesitate".timeout
	emit_signal("flameclaw")

func _on_flame_claw_flameclawturnover() -> void:
	$"Turn hesitate".start()
	await $"Turn hesitate".timeout
	emit_signal("lyx")
