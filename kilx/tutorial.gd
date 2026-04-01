extends Node2D

var start := false

func _ready():
	$Versus.play()
	
	await $Versus.animation_finished
	$Black.show()
	
	$Skip.show()
	$AnimatedSprite2D.show()
	$AnimatedSprite2D.play()
	await $AnimatedSprite2D.animation_finished
	$AnimatedSprite2D.hide()
	
	$AnimatedSprite2D2.show()
	$AnimatedSprite2D2.play()
	await $AnimatedSprite2D2.animation_finished
	$AnimatedSprite2D2.hide()
	
	$Okay.show()
	$Okay.play()
	$t.show()
	$t.play()
	start = true

signal interact1
signal interact2
signal interact3
var ignore := false

func _process(_delta):
	if start:
		if frame == 1:
			$Timer.start()
		if frame == 2:
			if ignore:
				pass
			else:
				$t.pause()
				if Input.is_action_pressed("Interact"):
					ignore = true
					$t.play()
		if frame == 3:
			if ignore:
				pass
			else:
				$t.pause()
				if Input.is_action_pressed("Interact"):
					ignore = true
					$t.play()
		if frame == 4:
			if ignore:
				pass
			else:
				$t.pause()
				$Continue.hide()
				emit_signal("interact1")
				ignore = true
		if hovercount == 3:
			hovercount += 1
			$t.play()
		if frame == 5:
			if ignore:
				pass
			else:
				$Box.hide()
				$Words.hide()
				$t.pause()
				emit_signal("interact1")
				ignore = true
		if framefive:
			$t.play()
			framefive = false
		if frame == 6:
			if ignore:
				pass
			else:
				$t.pause()
				emit_signal("interact2")
				ignore = true
		if frameseven:
			$t.play()
			frameseven = false
		if frame == 8:
			if ignore:
				pass
			else:
				$t.pause()
				emit_signal("interact3")
				ignore = true
		if framenine:
			$t.play()
			framenine = false
		if frame == 9:
			$Continue.show()
			if ignore:
				pass
			else:
				$t.pause()
				if Input.is_action_pressed("Interact"):
					ignore = true
					$t.play()
		if frame == 10:
			if ignore:
				pass
			else:
				$t.pause()
				if Input.is_action_pressed("Interact"):
					ignore = true
					$t.play()
		if frame == 11:
			if ignore:
				pass
			else:
				$t.pause()
				if Input.is_action_pressed("Interact"):
					ignore = true
					$t.play()
		if frame == 12:
			if ignore:
				pass
			else:
				$t.pause()
				if Input.is_action_pressed("Interact"):
					ignore = true
					$t.play()
		if frame == 13:
			if ignore:
				pass
			else:
				$t.pause()
				if Input.is_action_pressed("Interact"):
					ignore = true
					$t.play()
		if frame == 14:
			if ignore:
				pass
			else:
				$t.pause()
				if Input.is_action_pressed("Interact"):
					ignore = true
					$t.play()
		if frame == 15:
			$Continue.hide()
			if ignore:
				pass
			else:
				$t.pause()
				if Input.is_action_pressed("Escape"):
					ignore = true
					$t.play()
		if frame == 16:
			$Continue.show()
			if ignore:
				pass
			else:
				$t.pause()
				if Input.is_action_pressed("Interact"):
					ignore = true
					$t.play()
		if frame == 17:
			$Continue.hide()
			$Okay.hide()
			await $t.animation_finished
			if is_inside_tree():
				get_tree().change_scene_to_file("res://arena_1.tscn")

func _on_timer_timeout() -> void:
	$Continue.show()

var frame := 0

func _on_t_frame_changed() -> void:
	frame += 1
	ignore = false

signal hover
var firsttime := true
var framefive := false
var frameseven := false

func _on_interact_1_tbc() -> void:
	if firsttime:
		emit_signal("hover")
		$Box.show()
		$Guy.show()
		$Hit.show()
		$Hit2.show()
		$Words.show()
		firsttime = false
	else:
		framefive = true
		print("framefive is true")

var hovercount := 0
func _on_hover_1_hover_1() -> void:
	$Guy.hide()
	hovercount += 1
func _on_hover_2_hover_2() -> void:
	$Hit.hide()
	hovercount += 1
func _on_hover_3_hover_3() -> void:
	$Hit2.hide()
	hovercount += 1

func _on_interact_2_tbc() -> void:
	frameseven = true

var framenine := false

func _on_hover_2_interaction_3() -> void:
	framenine = true
