extends Node2D

signal lyx
signal levri
signal venomking
signal goopy
signal goober

signal LyxTurn
signal LevriTurn
signal GoopyTurn
signal VenomKingTurn
signal GooberTurn

func _on_arena_3_start() -> void:
	emit_signal("lyx")

func _on_lyx() -> void:
	$LyxTurn.show()
	$LyxTurn.play()
	emit_signal("LyxTurn")
	
	await $LyxTurn.animation_finished
	$LyxTurn.hide()

func _on_levri() -> void:
	efficient_trait()
	
	if efficienttrait:
		if lyxdead:
			$LevriTurn.show()
			$LevriTurn.play()
			emit_signal("LevriTurn")
			
			await $LevriTurn.animation_finished
			$LevriTurn.hide()
		else:
			emit_signal("lyx")
			efficienttrait = false
			efficienttraitdone = true
	else:
		$LevriTurn.show()
		$LevriTurn.play()
		emit_signal("LevriTurn")
		
		await $LevriTurn.animation_finished
		$LevriTurn.hide()

func _on_goopy() -> void:
	$GoopyTurn.show()
	$GoopyTurn.play()
	await $GoopyTurn.animation_finished
	$GoopyTurn.hide()
	emit_signal("GoopyTurn")

func _on_venomking() -> void:
	$VenomKingTurn.show()
	$VenomKingTurn.play()
	await $VenomKingTurn.animation_finished
	$VenomKingTurn.hide()
	emit_signal("VenomKingTurn")

func _on_goober() -> void:
	$GooberTurn.show()
	$GooberTurn.play()
	await $GooberTurn.animation_finished
	$GooberTurn.hide()
	emit_signal("GooberTurn")


func _on_lyx_lyxturnover() -> void:
	$"Turn hesitate".start()
	await $"Turn hesitate".timeout
	emit_signal("levri")

func _on_levri_levriturnover() -> void:
	$"Turn hesitate".start()
	await $"Turn hesitate".timeout
	if calculatedstatus >= 1 and calculatedstatus <= 1:
		if venomkingdead:
			if goopydead: # if Goopy is dead
				if venomkingdead: # if Venomking is also dead
					emit_signal("goober")
					print("goober's turn because levri's ended")
				else:# If just Goopy is dead
					emit_signal("venomking")
					print("venomking's turn because levri's ended")
			else: #If Goopy is alive
				emit_signal("goopy")
				print("goopy's turn because levri's ended")
		else:
			emit_signal("levricalculatedstatus")
			calculatedstatus += 1
	elif goopydead: # if Goopy is dead
		if venomkingdead: # if Venomking is also dead
			emit_signal("goober")
			print("goober's turn because levri's ended")
		else:# If just Goopy is dead
			emit_signal("venomking")
			print("venomking's turn because levri's ended")
	else: #If Goopy is alive
		emit_signal("goopy")
		print("goopy's turn because levri's ended")

var goopynotdone := true

func _on_goopy_goopyturnover() -> void:
	$"Turn hesitate".start()
	await $"Turn hesitate".timeout
	if goopyburn >= 1 and goopyburn <= 3 and goopynotdone:
		emit_signal("goopyburnstatus")
		goopyburn += 1
		goopynotdone = false
	elif venomkingdead: #If venomking is dead
		if gooberdead: # If Goober is also dead
			if lyxdead: #If Lyx is also dead
				emit_signal("levri")
				turn_over()
				goopynotdone = true
			else: # If Lyx is alive
				emit_signal("lyx")
				turn_over()
				goopynotdone = true
		else: # If Goober isn't dead
			emit_signal("goober")
			print("goober's turn because goopy's ended")
			goopynotdone = true
	else: # If Venomking isn't dead
		emit_signal("venomking")
		print("venomking's turn because goopy's turn is over")
		goopynotdone = true

var venomkingnotdone := true

func _on_venom_king_venomkingturnover() -> void:
	$"Turn hesitate".start()
	await $"Turn hesitate".timeout
	if venomkingburn >= 1 and venomkingburn <= 3 and venomkingnotdone:
		emit_signal("venomkingburnstatus")
		venomkingburn += 1
		venomkingnotdone = false
	elif gooberdead: # If Goober is dead
		if lyxdead: #If Lyx is also dead
			emit_signal("levri")
			turn_over()
			venomkingnotdone = true
		else: # If Lyx isn't dead
			emit_signal("lyx")
			turn_over()
			venomkingnotdone = true
	else: # If Goober isn't dead
		emit_signal("goober")
		print("goober's turn because venomking's ended")
		venomkingnotdone = true

var goobernotdone := true

func _on_goober_gooberturnover() -> void:
	$"Turn hesitate".start()
	await $"Turn hesitate".timeout
	if gooberburn >= 1 and gooberburn <= 3 and goobernotdone:
		emit_signal("gooberburnstatus")
		gooberburn += 1
		goobernotdone = false
	elif lyxdead:
		emit_signal("levri")
		goobernotdone = true
		turn_over()
	else:
		emit_signal("lyx")
		goobernotdone = true
		turn_over()


func _on_spells_royalorder_over() -> void:
	royalorder = true
	$"Turn hesitate".start()
	await $"Turn hesitate".timeout
	if lyxdead:
		emit_signal("levri")
	else:
		emit_signal("lyx")
	
	turn_over()
	royalorder = false

func royal_order_burn_stats():
	if calculatedstatus >= 1 and calculatedstatus <= 1:
		emit_signal("levricalculatedstatus")
		calculatedstatus += 1
	if venomkingburn >= 1 and venomkingburn <= 3:
		if venomkingdead:
			pass
		else:
			emit_signal("venomkingburnstatus")
			venomkingburn += 1
	if goopyburn >= 1 and goopyburn <= 3:
		if goopydead:
			pass
		else:
			emit_signal("goopyburnstatus")
			goopyburn += 1
	if gooberburn >= 1 and gooberburn <= 3:
		if gooberdead:
			pass
		else:
			emit_signal("gooberburnstatus")
			gooberburn += 1

func turn_over():
	if levriguardon:
		emit_signal("guardoff")
	if lyxguardon:
		emit_signal("guardofflyx")
	if lyxheavyguardon:
		emit_signal("heavyguardofflyx")
	if venomkingguardon:
		if venomkingshieldduration >= 2:
			emit_signal("venomkingshieldoff")
		elif venomkingshieldduration >= 1:
			venomkingshieldduration += 1
			print(venomkingshieldduration)
		else:
			emit_signal("venomkingshieldoff")
	if goopyguardon:
		if goopyshieldduration >= 2:
			emit_signal("goopyshieldoff")
		elif goopyshieldduration >= 1:
			goopyshieldduration += 1
		else:
			emit_signal("goopyshieldoff")
	if gooberguardon:
		if goobershieldduration >= 2:
			emit_signal("goobershieldoff")
		elif goobershieldduration >= 1:
			goobershieldduration += 1
		else:
			emit_signal("goobershieldoff")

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

func efficient_trait():
	if efficienttraitdone:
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
signal venomkingburnstatus
signal goopyburnstatus
signal gooberburnstatus
signal guardoff

var venomkingburn := 0
var goopyburn := 0
var gooberburn := 0
var levriguardon := false
var royalorder := false

func _on_spells_ripvenomking_over() -> void:
	if venomkingdead:
		pass
	else:
		venomkingburn = 0
		venomkingburn += 1

func _on_spells_ripgoopy_over() -> void:
	if goopydead:
		pass
	else:
		goopyburn = 0
		goopyburn += 1

func _on_spells_ripgoober_over() -> void:
	if gooberdead:
		pass
	else:
		gooberburn = 0
		gooberburn += 1

func _on_spells_guard_over() -> void:
	levriguardon = true

# Enemy
signal venomkingshieldoff
signal goopyshieldoff
signal goobershieldoff

var venomkingguardon := false
var goopyguardon := false
var gooberguardon := false

var venomkingdead := false
var goopydead := false
var gooberdead := false
var lyxdead := false

func _on_venom_king_venomkingisdead() -> void:
	venomkingdead = true
func _on_goopy_goopyisdead() -> void:
	goopydead = true
func _on_goober_gooberisdead() -> void:
	gooberdead = true
func _on_lyx_lyxisdead() -> void:
	lyxdead = true

signal levricalculatedstatus
var calculatedstatus = 0

func _on_spells_calculatedlevri_over() -> void:
	if levriguardon:
		pass
	else:
		calculatedstatus = 0
		calculatedstatus += 1

var goopyshieldduration := 0
var goobershieldduration := 0
var venomkingshieldduration := 0

func _on_spells_coingoopy_over() -> void:
	goopyguardon = true
	goopyshieldduration = 0
	goopyshieldduration += 1

func _on_spells_coingoober_over() -> void:
	gooberguardon = true
	goobershieldduration = 0
	goobershieldduration += 1

func _on_spells_silent_over() -> void:
	venomkingguardon = true
	venomkingshieldduration = 0
	venomkingshieldduration += 1
