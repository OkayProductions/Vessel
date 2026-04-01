extends Node2D

signal hideidle
signal showidle

signal mouthlyx_over
signal mouthlevri_over
signal coingoober_over

func _on_goober_mouthlyx() -> void:
	emit_signal("hideidle")
	$GooberAttack.show()
	$GooberAttack.play()
	await $GooberAttack.animation_finished
	$"Mouth (Lyx)".show()
	$"Mouth (Lyx)".play("default")
	$MouthSfx.play()
	
	await $"Mouth (Lyx)".animation_finished
	$GooberAttack.stop()
	$GooberAttack.hide()
	$"Mouth (Lyx)".hide()
	emit_signal("mouthlyx_over")
	emit_signal("showidle")

func _on_goober_mouthlevri() -> void:
	emit_signal("hideidle")
	$GooberAttack.show()
	$GooberAttack.play()
	await $GooberAttack.animation_finished
	$"Mouth (Levri)".show()
	$"Mouth (Levri)".play("default")
	$MouthSfx.play()
	
	await $"Mouth (Levri)".animation_finished
	$GooberAttack.stop()
	$GooberAttack.hide()
	$"Mouth (Levri)".hide()
	emit_signal("mouthlevri_over")
	emit_signal("showidle")

func _on_goober_coingoober() -> void:
	emit_signal("hideidle")
	$GooberAttack.show()
	$GooberAttack.play()
	await $GooberAttack.animation_finished
	$"Coin (Goober)".show()
	$"Coin (Goober)".play("default")
	$CoinSfx.play()
	
	await $"Coin (Goober)".animation_finished
	$GooberAttack.stop()
	$GooberAttack.hide()
	$"Coin (Goober)".play("Coin")
	emit_signal("coingoober_over")
	emit_signal("showidle")

func _on_turns_goobershieldoff() -> void:
	$"Coin (Goober)".stop()
	$"Coin (Goober)".hide()

func _on_goober_goobershielddown() -> void:
	$"Coin (Goober)".stop()
	$"Coin (Goober)".hide()
