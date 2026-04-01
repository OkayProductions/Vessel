extends Node2D

signal hideidle
signal showidle

signal lyxfire_over
signal levrifire_over
signal lyxburn_over
signal levriburn_over
signal cauterize_over

func _on_flame_claw_lyxfire() -> void:
	emit_signal("hideidle")
	$FlameClawAttack.show()
	$FlameClawAttack.play()
	await $FlameClawAttack.animation_finished
	$"Fire (Lyx)".show()
	$"Fire (Lyx)".play("default")
	$FireSfx.play()
	
	await $"Fire (Lyx)".animation_finished
	$FlameClawAttack.stop()
	$FlameClawAttack.hide()
	$"Fire (Lyx)".hide()
	emit_signal("lyxfire_over")
	emit_signal("showidle")

func _on_flame_claw_levrifire() -> void:
	emit_signal("hideidle")
	$FlameClawAttack.show()
	$FlameClawAttack.play()
	await $FlameClawAttack.animation_finished
	$"Fire (Levri)".show()
	$"Fire (Levri)".play("default")
	$FireSfx.play()
	
	await $"Fire (Levri)".animation_finished
	$FlameClawAttack.stop()
	$FlameClawAttack.hide()
	$"Fire (Levri)".hide()
	emit_signal("levrifire_over")
	emit_signal("showidle")

func _on_flame_claw_lyxburn() -> void:
	emit_signal("hideidle")
	$FlameClawAttack.show()
	$FlameClawAttack.play()
	await $FlameClawAttack.animation_finished
	$"Burn (Lyx)".show()
	$"Burn (Lyx)".play("default")
	$BurnSfx.play()
	
	await $"Burn (Lyx)".animation_finished
	$FlameClawAttack.stop()
	$FlameClawAttack.hide()
	$"Burn (Lyx)".hide()
	emit_signal("lyxburn_over")
	emit_signal("showidle")

func _on_flame_claw_levriburn() -> void:
	emit_signal("hideidle")
	$FlameClawAttack.show()
	$FlameClawAttack.play()
	await $FlameClawAttack.animation_finished
	$"Burn (Levri)".show()
	$"Burn (Levri)".play("default")
	$BurnSfx.play()
	
	await $"Burn (Levri)".animation_finished
	$FlameClawAttack.stop()
	$FlameClawAttack.hide()
	$"Burn (Levri)".hide()
	emit_signal("levriburn_over")
	emit_signal("showidle")

func _on_flame_claw_cauterize() -> void:
	emit_signal("hideidle")
	$FlameClawAttack.show()
	$FlameClawAttack.play()
	await $FlameClawAttack.animation_finished
	$Cauterize.show()
	$Cauterize.play("default")
	$CauterizeSfx.play()
	
	await $Cauterize.animation_finished
	$FlameClawAttack.stop()
	$FlameClawAttack.hide()
	$Cauterize.hide()
	emit_signal("cauterize_over")
	emit_signal("showidle")

signal fcburnstatusover

func _on_turns_fcburnstatus() -> void:
	$BurnSfx.play()
	$"Burn (Levri)".show()
	$"Burn (Levri)".play("default")
	await $"Burn (Levri)".animation_finished
	$"Burn (Levri)".hide()
	emit_signal("fcburnstatusover")

func _on_flame_claw_missed() -> void:
	$Smoke.show()
	$Smoke.play("default")
	$SmokeSfx.play()
	
	await $Smoke.animation_finished
	$Smoke.hide()
