extends Node2D

signal idlehide
signal lyxnotyourturn

signal royalorder_over
signal strikezap_over
signal strikevortex_over
signal ripzap_over
signal ripvortex_over
signal rushzap_over
signal rushvortex_over
signal guard_over

func _process(_delta):
	if strikezap:
		strikezap = false
		emit_signal("idlehide")
		$LevriAttack.show()
		$LevriAttack.play()
		await $LevriAttack.animation_finished
		$StrikeZap.show()
		$StrikeZap.play("default")
		$LevriSwordSfx.play()
		$"Strike Timer".start()
		
		await $StrikeZap.animation_finished
		$LevriAttack.stop()
		$LevriAttack.hide()
		$StrikeZap.hide()
		emit_signal("strikezap_over")
	if strikevortex:
		strikevortex = false
		emit_signal("idlehide")
		$LevriAttack.show()
		$LevriAttack.play()
		await $LevriAttack.animation_finished
		$StrikeVortex.show()
		$StrikeVortex.play("default")
		$LevriSwordSfx.play()
		$"Strike Timer".start()
		
		await $StrikeVortex.animation_finished
		$LevriAttack.stop()
		$LevriAttack.hide()
		$StrikeVortex.hide()
		emit_signal("strikevortex_over")
	
	if ripzap:
		ripzap = false
		emit_signal("idlehide")
		$LevriAttack.show()
		$LevriAttack.play()
		await $LevriAttack.animation_finished
		$RipZap.show()
		$RipZap.play("default")
		$LevriSwordSfx3.play()
		
		await $RipZap.animation_finished
		$LevriAttack.stop()
		$LevriAttack.hide()
		$RipZap.hide()
		emit_signal("ripzap_over")
	if ripvortex:
		ripvortex = false
		emit_signal("idlehide")
		$LevriAttack.show()
		$LevriAttack.play()
		await $LevriAttack.animation_finished
		$RipVortex.show()
		$RipVortex.play("default")
		$LevriSwordSfx3.play()
		
		await $RipVortex.animation_finished
		$LevriAttack.stop()
		$LevriAttack.hide()
		$RipVortex.hide()
		emit_signal("ripvortex_over")
	
	if rushzap:
		rushzap = false
		emit_signal("idlehide")
		$LevriAttack.show()
		$LevriAttack.play()
		await $LevriAttack.animation_finished
		$RushZap.show()
		$RushZap.play("default")
		$RushSfx.play()
		
		await $RushZap.animation_finished
		$LevriAttack.stop()
		$LevriAttack.hide()
		$RushZap.hide()
		emit_signal("rushzap_over")
	if rushvortex:
		rushvortex = false
		emit_signal("idlehide")
		$LevriAttack.show()
		$LevriAttack.play()
		await $LevriAttack.animation_finished
		$RushVortex.show()
		$RushVortex.play("default")
		$RushSfx.play()
		
		await $RushVortex.animation_finished
		$LevriAttack.stop()
		$LevriAttack.hide()
		$RushVortex.hide()
		emit_signal("rushvortex_over")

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

signal choose
var strikezap := false
var strikevortex := false
func _on_strike_strike() -> void:
	emit_signal("choose")
	emit_signal("lyxnotyourturn")
func _on_ptsd_zapchosen() -> void:
	strikezap = true
func _on_ptsd_vortexchosen() -> void:
	strikevortex = true

signal chooserip
var ripzap := false
var ripvortex := false
func _on_rip_rip() -> void:
	emit_signal("chooserip")
	emit_signal("lyxnotyourturn")
func _on_ptsd_ripzapchosen() -> void:
	ripzap = true
func _on_ptsd_ripvortexchosen() -> void:
	ripvortex = true

signal chooserush
var rushzap := false
var rushvortex := false
func _on_rush_rush() -> void:
	emit_signal("chooserush")
	emit_signal("lyxnotyourturn")
func _on_ptsd_rushzapchosen() -> void:
	rushzap = true
func _on_ptsd_rushvortexchosen() -> void:
	rushvortex = true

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

func _on_levri_gaurddown() -> void:
	$Guard.stop()
	$Guard.hide()

func _on_turns_guardoff() -> void:
	$Guard.stop()
	$Guard.hide()

signal burnstatusoverzap
signal burnstatusovervortex

func _on_turns_zapburnstatus() -> void:
	$RipZap.show()
	$RipZap.play("default")
	$LevriSwordSfx3.play()
	await $RipZap.animation_finished
	$RipZap.hide()
	emit_signal("burnstatusoverzap")

func _on_turns_vortexburnstatus() -> void:
	$RipVortex.show()
	$RipVortex.play("default")
	$LevriSwordSfx3.play()
	await $RipVortex.animation_finished
	$RipVortex.hide()
	emit_signal("burnstatusovervortex")

func _on_strike_timer_timeout() -> void:
	$LevriSwordSfx2.play()
