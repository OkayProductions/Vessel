extends Node2D

signal hidezapidle
signal showzapidle

signal shocklyx_over
signal shocklevri_over
signal static_over
signal revivezap_over

func _on_ptsd_shocklyx() -> void:
	emit_signal("hidezapidle")
	$ZapAttack.show()
	$ZapAttack.play()
	await $ZapAttack.animation_finished
	$"Shock (Lyx)".show()
	$"Shock (Lyx)".play("default")
	$ShockSfx.play()
	
	await $"Shock (Lyx)".animation_finished
	$ZapAttack.stop()
	$ZapAttack.hide()
	$"Shock (Lyx)".hide()
	emit_signal("shocklyx_over")
	emit_signal("showzapidle")

func _on_ptsd_shocklevri() -> void:
	emit_signal("hidezapidle")
	$ZapAttack.show()
	$ZapAttack.play()
	await $ZapAttack.animation_finished
	$"Shock (Levri)".show()
	$"Shock (Levri)".play("default")
	$ShockSfx.play()
	
	await $"Shock (Levri)".animation_finished
	$ZapAttack.stop()
	$ZapAttack.hide()
	$"Shock (Levri)".hide()
	emit_signal("shocklevri_over")
	emit_signal("showzapidle")

func _on_ptsd_zapstatic() -> void:
	emit_signal("hidezapidle")
	$ZapAttack.show()
	$ZapAttack.play()
	await $ZapAttack.animation_finished
	$"Static".show()
	$"Static".play("default")
	$StaticSfx.play()
	
	await $"Static".animation_finished
	$ZapAttack.stop()
	$ZapAttack.hide()
	$"Static".play("Static")
	emit_signal("static_over")
	emit_signal("showzapidle")

func _on_ptsd_zaprevive() -> void:
	emit_signal("hidezapidle")
	$ZapAttack.show()
	$ZapAttack.play()
	await $ZapAttack.animation_finished
	$"Revive (Zap)".show()
	$"Revive (Zap)".play("default")
	$ZapReviveSfx.play()
	
	await $"Revive (Zap)".animation_finished
	$ZapAttack.stop()
	$ZapAttack.hide()
	$"Revive (Zap)".hide()
	emit_signal("revivezap_over")
	emit_signal("showzapidle")


func _on_ptsd_zapshielddown() -> void:
	$"Static".stop()
	$"Static".hide()

signal hidevortexidle
signal showvortexidle

signal breathlesslyx_over
signal breathlesslevri_over
signal incorporeal_over
signal revivevortex_over

func _on_ptsd_breathlesslyx() -> void:
	emit_signal("hidevortexidle")
	$VortexAttack.show()
	$VortexAttack.play()
	await $VortexAttack.animation_finished
	$"Breathless (Lyx)".show()
	$"Breathless (Lyx)".play("default")
	$BreathlessSfx.play()
	
	await $"Breathless (Lyx)".animation_finished
	$VortexAttack.stop()
	$VortexAttack.hide()
	$"Breathless (Lyx)".hide()
	emit_signal("breathlesslyx_over")
	emit_signal("showvortexidle")

func _on_ptsd_breathlesslevri() -> void:
	emit_signal("hidevortexidle")
	$VortexAttack.show()
	$VortexAttack.play()
	await $VortexAttack.animation_finished
	$"Breathless (Levri)".show()
	$"Breathless (Levri)".play("default")
	$BreathlessSfx.play()
	
	await $"Breathless (Levri)".animation_finished
	$VortexAttack.stop()
	$VortexAttack.hide()
	$"Breathless (Levri)".hide()
	emit_signal("breathlesslevri_over")
	emit_signal("showvortexidle")

func _on_ptsd_incorporeal() -> void:
	emit_signal("hidevortexidle")
	$VortexAttack.show()
	$VortexAttack.play()
	await $VortexAttack.animation_finished
	$IncorporealSfx.play()
	$Timer2.start()
func _on_timer_2_timeout():
	$VortexAttack.stop()
	$VortexAttack.hide()
	emit_signal("incorporeal_over")
	emit_signal("showvortexidle")

func _on_ptsd_vortexrevive() -> void:
	emit_signal("hidevortexidle")
	$VortexAttack.show()
	$VortexAttack.play()
	await $VortexAttack.animation_finished
	$"Revive (Vortex)".show()
	$"Revive (Vortex)".play("default")
	$VortexReviveSfx.play()
	
	await $"Revive (Vortex)".animation_finished
	$VortexAttack.stop()
	$VortexAttack.hide()
	$"Revive (Vortex)".hide()
	emit_signal("revivevortex_over")
	emit_signal("showvortexidle")

func _on_turns_zapshieldoff() -> void:
	$Static.hide()
	$Static.stop()
