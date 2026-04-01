extends Node2D

signal hideidle
signal showidle

signal impulsivelyx_over
signal impulsivelevri_over
signal calculatedlyx_over
signal calculatedlevri_over
signal silent_over
signal bribery_over
signal levricalculatedstatus_over

func _on_venom_king_impulsivelyx() -> void:
	emit_signal("hideidle")
	$VenomKingAttack.show()
	$VenomKingAttack.play()
	await $VenomKingAttack.animation_finished
	$"Impulsive (Lyx)".show()
	$"Impulsive (Lyx)".play("default")
	$ImpulsiveSfx.play()
	
	await $"Impulsive (Lyx)".animation_finished
	$VenomKingAttack.stop()
	$VenomKingAttack.hide()
	$"Impulsive (Lyx)".hide()
	emit_signal("impulsivelyx_over")
	emit_signal("showidle")

func _on_venom_king_impulsivelevri() -> void:
	emit_signal("hideidle")
	$VenomKingAttack.show()
	$VenomKingAttack.play()
	await $VenomKingAttack.animation_finished
	$"Impulsive (Levri)".show()
	$"Impulsive (Levri)".play("default")
	$ImpulsiveSfx.play()
	
	await $"Impulsive (Levri)".animation_finished
	$VenomKingAttack.stop()
	$VenomKingAttack.hide()
	$"Impulsive (Levri)".hide()
	emit_signal("impulsivelevri_over")
	emit_signal("showidle")

func _on_venom_king_calculatedlyx() -> void:
	emit_signal("hideidle")
	$VenomKingAttack.show()
	$VenomKingAttack.play()
	await $VenomKingAttack.animation_finished
	$"Calculated (Lyx)".show()
	$"Calculated (Lyx)".play("default")
	$CalculatedSfx.play()
	
	await $"Calculated (Lyx)".animation_finished
	$VenomKingAttack.stop()
	$VenomKingAttack.hide()
	$"Calculated (Lyx)".hide()
	emit_signal("calculatedlyx_over")
	emit_signal("showidle")

func _on_venom_king_calculatedlevri() -> void:
	emit_signal("hideidle")
	$VenomKingAttack.show()
	$VenomKingAttack.play()
	await $VenomKingAttack.animation_finished
	$"Calculated (Levri)".show()
	$"Calculated (Levri)".play("default")
	$CalculatedSfx.play()
	
	await $"Calculated (Levri)".animation_finished
	$VenomKingAttack.stop()
	$VenomKingAttack.hide()
	$"Calculated (Levri)".hide()
	emit_signal("calculatedlevri_over")
	emit_signal("showidle")

func _on_venom_king_silent() -> void:
	emit_signal("hideidle")
	$VenomKingAttack.show()
	$VenomKingAttack.play()
	await $VenomKingAttack.animation_finished
	$Silent.show()
	$Silent.play("default")
	$SilentSfx.play()
	
	await $Silent.animation_finished
	$VenomKingAttack.stop()
	$VenomKingAttack.hide()
	$Silent.play("Silent")
	emit_signal("silent_over")
	emit_signal("showidle")

func _on_venom_king_bribery() -> void:
	emit_signal("hideidle")
	$VenomKingAttack.show()
	$VenomKingAttack.play()
	await $VenomKingAttack.animation_finished
	$Bribery.show()
	$Bribery.play("default")
	$BriberySfx.play()
	
	await $Bribery.animation_finished
	$VenomKingAttack.stop()
	$VenomKingAttack.hide()
	$Bribery.hide()
	emit_signal("bribery_over")
	emit_signal("showidle")

func _on_turns_venomkingshieldoff() -> void:
	$Silent.stop()
	$Silent.hide()

func _on_turns_levricalculatedstatus() -> void:
	$"Calculated (Levri)".show()
	$"Calculated (Levri)".play("default")
	$CalculatedSfx.play()
	await $"Calculated (Levri)".animation_finished
	$"Calculated (Levri)".hide()
	emit_signal("levricalculatedstatus_over")


func _on_venom_king_venomkingshielddown() -> void:
	$Silent.stop()
	$Silent.hide()
