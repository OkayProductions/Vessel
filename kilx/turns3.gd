extends Node2D

signal lyx
signal levri
signal enemy

signal LyxTurn
signal LevriTurn
signal enemyturn

func _on_arena_3_start() -> void:
	emit_signal("lyx")

func _on_lyx() -> void:
	$LyxTurn.show()
	$LyxTurn.play()
	emit_signal("LyxTurn")
	
	await $LyxTurn.animation_finished
	$LyxTurn.hide()

func _on_levri() -> void:
	for i in range(1):
		efficient_trait()
		
	if efficienttrait:
		emit_signal("lyx")
		efficienttrait = false
		efficienttraitdone = true
	else:
		$LevriTurn.show()
		$LevriTurn.play()
		emit_signal("LevriTurn")
		
		await $LevriTurn.animation_finished
		$LevriTurn.hide()

# Insert "enemy" here


func _on_lyx_lyxturnover() -> void:
	$"Turn hesitate".start()
	await $"Turn hesitate".timeout
	emit_signal("levri")

func _on_levri_levriturnover() -> void:
	$"Turn hesitate".start()
	await $"Turn hesitate".timeout
	emit_signal("enemy")

func _on_enemy_enemyturnover() -> void:
	$"Turn hesitate".start()
	await $"Turn hesitate".timeout
	if burn >= 1 and burn <= 2:
		emit_signal("burnstatus")
		burn += 1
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
signal burnstatus
signal guardoff

var burn := 0
var levriguardon := false

func _on_spells_rip_over() -> void:
	burn = 0
	burn += 1

func _on_spells_burnstatusover() -> void:
	$"Turn hesitate".start()
	await $"Turn hesitate".timeout
	emit_signal("lyx")

func _on_spells_guard_over() -> void:
	levriguardon = true

# Enemy
