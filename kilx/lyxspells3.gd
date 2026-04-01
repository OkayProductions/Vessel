extends Node2D

signal lyx_guard_over
signal heavyguard_over
signal aid_over
signal giver_over

func _on_guard_guard() -> void:
	$LyxAttack.show()
	$LyxAttack.play()
	await $LyxAttack.animation_finished
	$Guard.show()
	$Guard.play("default")
	$ShieldSoundSfx.play()
	
	await $Guard.animation_finished
	$LyxAttack.stop()
	$LyxAttack.hide()
	$Guard.play("guard")
	emit_signal("lyx_guard_over")

func _on_heavy_guard_heavyguard() -> void:
	$LyxAttack.show()
	$LyxAttack.play()
	await $LyxAttack.animation_finished
	$"Heavy Guard".show()
	$"Heavy Guard".play("default")
	$ShieldSoundSfx.play()
	
	await $"Heavy Guard".animation_finished
	$LyxAttack.stop()
	$LyxAttack.hide()
	$"Heavy Guard".play("HeavyGuard")
	emit_signal("heavyguard_over")

func _on_aid_aid() -> void:
	$LyxAttack.show()
	$LyxAttack.play()
	await $LyxAttack.animation_finished
	$Aid.show()
	$Aid.play("default")
	$HealSound.play()
	
	await $Aid.animation_finished
	$LyxAttack.stop()
	$LyxAttack.hide()
	$Aid.hide()
	emit_signal("aid_over")

func _on_giver_giver() -> void:
	$LyxAttack.show()
	$LyxAttack.play()
	await $LyxAttack.animation_finished
	$Giver.show()
	$Giver.play("default")
	$HealSound2.play()
	
	await $Giver.animation_finished
	$LyxAttack.stop()
	$LyxAttack.hide()
	$Giver.hide()
	emit_signal("giver_over")


func _on_lyx_lyxguarddown() -> void:
	$Guard.stop()
	$Guard.hide()

func _on_turns_guardofflyx() -> void:
	$Guard.stop()
	$Guard.hide()

func _on_levri_heavyguarddown() -> void:
	$"Heavy Guard".stop()
	$"Heavy Guard".hide()

func _on_turns_heavyguardofflyx() -> void:
	$"Heavy Guard".stop()
	$"Heavy Guard".hide()
