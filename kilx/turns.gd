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
	emit_signal("LyxTurn")
	
	await $LyxTurn.animation_finished
	$LyxTurn.hide()

func _on_levri() -> void:
	efficient_trait()
	
	if efficientpass:
		$LevriTurn.show()
		$LevriTurn.play()
		emit_signal("LevriTurn")
		
		await $LevriTurn.animation_finished
		$LevriTurn.hide()
	elif efficienttrait:
		emit_signal("lyx")
		efficienttrait = false
		efficienttraitdone = true
	else:
		$LevriTurn.show()
		$LevriTurn.play()
		emit_signal("LevriTurn")
		await $LevriTurn.animation_finished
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
	if fcburn >= 1 and fcburn <= 3:
		emit_signal("fcburnstatus")
		fcburn += 1
	else:
		emit_signal("flameclaw")

func _on_flame_claw_flameclawturnover() -> void:
	$"Turn hesitate".start()
	await $"Turn hesitate".timeout
	if burn >= 1 and burn <= 2:
		emit_signal("burnstatus")
		burn += 1
	else:
		if lyxdead:
			emit_signal("levri")
		else:
			emit_signal("lyx")
	
	if levriguardon:
		emit_signal("guardoff")
	if lyxguardon:
		emit_signal("guardofflyx")
	if lyxheavyguardon:
		emit_signal("heavyguardofflyx")

func _on_spells_royalorder_over() -> void:
	$"Turn hesitate".start()
	await $"Turn hesitate".timeout
	if burn >= 1 and burn <= 2:
		emit_signal("burnstatus")
		burn += 1
	else:
		if lyxdead:
			emit_signal("levri")
		else:
			emit_signal("lyx")
	
	if lyxguardon:
		emit_signal("guardofflyx")
	if lyxheavyguardon:
		emit_signal("heavyguardofflyx")

# Lyx
signal guardofflyx
signal heavyguardofflyx

var lyxguardon := false
var lyxheavyguardon := false
var efficienttrait := false
var efficienttraitdone := false
var lyxdead := false

func _on_spells_lyx_guard_over() -> void:
	lyxguardon = true

func _on_spells_heavyguard_over() -> void:
	lyxheavyguardon = true

var efficientpass := false

func efficient_trait():
	if lyxdead:
		efficientpass = true
	elif efficienttraitdone:
		pass
	else:
		var random_float = randf()
		
		if random_float < 0.25:
			pass
		elif random_float < 0.50:
			pass
		elif random_float < 0.75:
			pass
		else:
			efficienttrait = true

func _on_lyx_lyxdead() -> void:
	lyxdead = true

# Levri
signal burnstatus
signal guardoff

var burn := 0
var levriguardon := false

func _on_spells_rip_over() -> void:
	if rip_missed:
		rip_missed = false
		pass
	else:
		burn = 0
		burn += 1

func _on_spells_burnstatusover() -> void:
	$"Turn hesitate".start()
	await $"Turn hesitate".timeout
	if lyxdead:
		emit_signal("levri")
	else:
		emit_signal("lyx")

func _on_spells_guard_over() -> void:
	levriguardon = true

# FlameClaw
signal fcburnstatus
var fcburn = 0

func _on_flame_claw_statusbegone() -> void:
	burn = 0

func _on_spells_levriburn_over() -> void:
	if levriguardon:
		pass
	else:
		fcburn = 0
		fcburn += 1

func _on_spells_fcburnstatusover() -> void:
	$"Turn hesitate".start()
	await $"Turn hesitate".timeout
	emit_signal("flameclaw")

func _on_spells_lyxburn_over() -> void:
	if lyxguardon:
		pass

func _on_spells_fcburnstatusoverlyx() -> void:
	$"Turn hesitate".start()
	await $"Turn hesitate".timeout
	emit_signal("levri")

var rip_missed := false

func _on_flame_claw_ripmissed() -> void:
	rip_missed = true
