extends Node2D

signal royalorder_over
signal strike_over
signal rip_over
signal rush_over
signal guard_over

func _on_royal_order_royalorder() -> void:
	$LevriAttack.show()
	$LevriAttack.play()
	await $LevriAttack.animation_finished
	$"Royal Order".show()
	$"Royal Order".play("default")
	$RoyalOrderSfx.play()
	
	await $"Royal Order".animation_finished
	$LevriAttack.stop()
	$LevriAttack.hide()
	$"Royal Order".hide()
	emit_signal("royalorder_over")

func _on_strike_strike() -> void:
	$LevriAttack.show()
	$LevriAttack.play()
	await $LevriAttack.animation_finished
	$Strike.show()
	$Strike.play("default")
	$LevriSwordSfx.play()
	$"Strike Timer".start()
	
	await $Strike.animation_finished
	$LevriAttack.stop()
	$LevriAttack.hide()
	$Strike.hide()
	emit_signal("strike_over")

func _on_strike_timer_timeout() -> void:
	$LevriSwordSfx2.play()

func _on_rip_rip() -> void:
	$LevriAttack.show()
	$LevriAttack.play()
	await $LevriAttack.animation_finished
	$Rip.show()
	$Rip.play("default")
	$LevriSwordSfx3.play()
	
	await $Rip.animation_finished
	$LevriAttack.stop()
	$LevriAttack.hide()
	$Rip.hide()
	emit_signal("rip_over")

func _on_rush_rush() -> void:
	$LevriAttack.show()
	$LevriAttack.play()
	await $LevriAttack.animation_finished
	$Rush.show()
	$Rush.play("default")
	$RushSfx.play()
	
	await $Rush.animation_finished
	$LevriAttack.stop()
	$LevriAttack.hide()
	$Rush.hide()
	emit_signal("rush_over")
	print("spell finished")

func _on_guard_guard() -> void:
	$LevriAttack.show()
	$LevriAttack.play()
	await $LevriAttack.animation_finished
	$Guard.show()
	$Guard.play("default")
	$ShieldSoundSfx.play()
	
	await $Guard.animation_finished
	$LevriAttack.stop()
	$LevriAttack.hide()
	$Guard.play("Guard")
	emit_signal("guard_over")

signal burnstatusover

func _on_turns_burnstatus() -> void:
	$Rip.show()
	$Rip.play("default")
	$LevriSwordSfx3.play()
	await $Rip.animation_finished
	$Rip.hide()
	emit_signal("burnstatusover")

func _on_levri_gaurddown() -> void:
	$Guard.stop()
	$Guard.hide()

func _on_turns_guardoff() -> void:
	$Guard.stop()
	$Guard.hide()
