extends Node2D

signal lyx
signal levri
signal zap
signal vortex

signal LyxTurn
signal LevriTurn
signal ZapTurn
signal VortexTurn

func _on_arena_2_start() -> void:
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

func _on_zap() -> void:
	$ZapTurn.show()
	$ZapTurn.play()
	await $ZapTurn.animation_finished
	$ZapTurn.hide()
	emit_signal("ZapTurn")

func _on_vortex() -> void:
	$VortexTurn.show()
	$VortexTurn.play()
	await $VortexTurn.animation_finished
	$VortexTurn.hide()
	emit_signal("VortexTurn")


func _on_lyx_lyxturnover() -> void:
	$"Turn hesitate".start()
	await $"Turn hesitate".timeout
	emit_signal("levri")

func _on_levri_levriturnover() -> void:
	$"Turn hesitate".start()
	await $"Turn hesitate".timeout
	if zapdead:
		emit_signal("vortex")
	else:
		emit_signal("zap")

func _on_ptsd_zapturnover() -> void:
	$"Turn hesitate".start()
	await $"Turn hesitate".timeout
	if zapburn >= 1 and zapburn <= 2:
		emit_signal("zapburnstatus")
		zapburn += 1
	else:
		if vortexdead:
			if lyxdead:
				emit_signal("levri")
				_on_turn_over()
			else:
				emit_signal("lyx")
				_on_turn_over()
		else:
			emit_signal("vortex")

func _on_ptsd_vortexturnover() -> void:
	$"Turn hesitate".start()
	await $"Turn hesitate".timeout
	if vortexburn >= 1 and vortexburn <= 2:
		emit_signal("vortexburnstatus")
		vortexburn += 1
	else:
		if lyxdead:
			emit_signal("levri")
			_on_turn_over()
		else:
			emit_signal("lyx")
			_on_turn_over()

func _on_turn_over():
		if levriguardon:
			emit_signal("guardoff")
		if lyxguardon:
			emit_signal("guardofflyx")
		if lyxheavyguardon:
			emit_signal("heavyguardofflyx")
		if zapshield == 1:
			zapshield += 1
			print(zapshield)
		elif zapshield == 2:
			emit_signal("zapshieldoff")
			print("zapshieldoff")
		if vortexshield == 1:
			vortexshield += 1
			print(vortexshield)
		elif vortexshield == 2:
			emit_signal("vortexshieldoff")
			print("vortexshieldoff")

var royalorder := false

func _on_spells_royalorder_over() -> void:
	royalorder = true
	$"Turn hesitate".start()
	await $"Turn hesitate".timeout
	if zapburn >= 1 and zapburn <= 2:
		emit_signal("zapburnstatus")
		zapburn += 1
	if vortexburn >= 1 and vortexburn <= 2:
		emit_signal("vortexburnstatus")
		vortexburn += 1
	elif lyxdead:
		emit_signal("levri")
		royalorder = false
	else:
		emit_signal("lyx")
		royalorder = false

# Lyx
signal guardofflyx
signal heavyguardofflyx

var lyxguardon := false
var lyxheavyguardon := false
var efficienttrait := false
var efficienttraitdone := false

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

# Levri
signal zapburnstatus
signal vortexburnstatus
signal guardoff

var zapburn := 0
var vortexburn := 0
var levriguardon := false

func _on_spells_ripzap_over() -> void:
	zapburn = 0
	zapburn += 1
func _on_spells_ripvortex_over() -> void:
	vortexburn = 0
	vortexburn += 1

func _on_spells_burnstatusoverzap() -> void:
	print("it knows the status is over")
	if royalorder:
		pass
		print("it thinks royal order is true")
	else:
		print("it knows that royal order is not true")
		if vortexdead:
			print("it thinks vortex is dead")
			$"Turn hesitate".start()
			await $"Turn hesitate".timeout
			if lyxdead:
				emit_signal("levri")
			else:
				emit_signal("lyx")
		else:
			print("it knows that vrotex is meant to go")
			$"Turn hesitate".start()
			await $"Turn hesitate".timeout
			emit_signal("vortex")

func _on_spells_burnstatusovervortex() -> void:
	if royalorder:
		pass
	else:
		$"Turn hesitate".start()
		await $"Turn hesitate".timeout
		if lyxdead:
			emit_signal("levri")
		else:
			emit_signal("lyx")

func _on_spells_guard_over() -> void:
	levriguardon = true

# Enemy
signal zapshieldoff
signal vortexshieldoff

var zapshield := 0
var vortexshield := 0

func _on_spells_static_over() -> void:
	zapshield = 0
	zapshield += 1

func _on_spells_incorporeal_over() -> void:
	vortexshield = 0
	vortexshield += 1


var zapdead := false
var vortexdead := false
var lyxdead := false
func _on_ptsd_vortexisdead() -> void:
	vortexdead = true
func _on_ptsd_zapisdead() -> void:
	zapdead = true
func _on_lyx_lyxdead() -> void:
	lyxdead = true
