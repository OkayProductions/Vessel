extends Node2D

signal hideidle
signal showidle

signal handlyx_over
signal handlevri_over
signal coingoopy_over

func _on_goopy_handlyx() -> void:
	emit_signal("hideidle")
	$GoopyAttack.show()
	$GoopyAttack.play()
	await $GoopyAttack.animation_finished
	$"Hand (Lyx)".show()
	$"Hand (Lyx)".play("default")
	$HandSfx.play()
	
	await $"Hand (Lyx)".animation_finished
	$GoopyAttack.stop()
	$GoopyAttack.hide()
	$"Hand (Lyx)".hide()
	emit_signal("handlyx_over")
	emit_signal("showidle")

func _on_goopy_handlevri() -> void:
	emit_signal("hideidle")
	$GoopyAttack.show()
	$GoopyAttack.play()
	await $GoopyAttack.animation_finished
	$"Hand (Levri)".show()
	$"Hand (Levri)".play("default")
	$HandSfx.play()
	
	await $"Hand (Levri)".animation_finished
	$GoopyAttack.stop()
	$GoopyAttack.hide()
	$"Hand (Levri)".hide()
	emit_signal("handlevri_over")
	emit_signal("showidle")

func _on_goopy_coingoopy() -> void:
	emit_signal("hideidle")
	$GoopyAttack.show()
	$GoopyAttack.play()
	await $GoopyAttack.animation_finished
	$"Coin (Goopy)".show()
	$"Coin (Goopy)".play("default")
	$CoinSfx.play()
	
	await $"Coin (Goopy)".animation_finished
	$GoopyAttack.stop()
	$GoopyAttack.hide()
	$"Coin (Goopy)".play("Coin")
	emit_signal("coingoopy_over")
	emit_signal("showidle")

func _on_turns_goopyshieldoff() -> void:
	$"Coin (Goopy)".stop()
	$"Coin (Goopy)".hide()

func _on_goopy_goopyshielddown() -> void:
	$"Coin (Goopy)".stop()
	$"Coin (Goopy)".hide()
