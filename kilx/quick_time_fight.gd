extends Node2D

var currentframe := 0
var sectionnotdone := true
var approved := false
var part1 := false
var part2 := false
var part3 := false
var part4 := false
var part5 := false
var part6 := false
var part7 := false
var part8 := false
var part9 := false
var part10 := false
var part11 := false

func _ready():
	$Animation1.play()
	currentframe = 0
	part1 = true

func _process(_delta):
	if part1:
		if currentframe == 8 or currentframe == 9 or currentframe == 10:
			if sectionnotdone:
				$"1Up".show()
				if Input.is_action_just_pressed("Up"):
					$"1Up".hide()
					approved = true
					sectionnotdone = false
					
					await $Animation1.animation_finished
					part1 = false
					part2 = true
					currentframe = 0
					$Animation2.show()
					$Animation2.play()
					approved = false
					sectionnotdone = true
	if part2:
		if currentframe == 6 or currentframe == 7 or currentframe == 8:
			if sectionnotdone:
				$"2Right".show()
				if Input.is_action_just_pressed("Right"):
					$"2Right".hide()
					approved = true
					sectionnotdone = false
					
					await $Animation2.animation_finished
					part2 = false
					part3 = true
					currentframe = 0
					$Animation3.show()
					$Animation3.play()
					approved = false
					sectionnotdone = true
	if part3:
		if currentframe == 7 or currentframe == 8 or currentframe == 9:
			if sectionnotdone:
				$"3Down".show()
				if Input.is_action_just_pressed("Down"):
					$"3Down".hide()
					approved = true
					sectionnotdone = false
					
					await $Animation3.animation_finished
					part3 = false
					part4 = true
					currentframe = 0
					$Animation4.show()
					$Animation4.play()
					approved = false
					sectionnotdone = true
	if part4:
		if currentframe == 10 or currentframe == 11 or currentframe == 12:
			if sectionnotdone:
				$"4Left".show()
				if Input.is_action_just_pressed("Left"):
					$"4Left".hide()
					approved = true
					sectionnotdone = false
					
					await $Animation4.animation_finished
					part4 = false
					part5 = true
					currentframe = 0
					$Animation5.show()
					$Animation5.play()
					approved = false
					sectionnotdone = true
	if part5:
		if currentframe == 4 or currentframe == 5 or currentframe == 6:
			if sectionnotdone:
				$"5Left".show()
				if Input.is_action_just_pressed("Left"):
					$"5Left".hide()
					approved = true
					sectionnotdone = false
					
					await $Animation5.animation_finished
					part5 = false
					part6 = true
					currentframe = 0
					$Animation6.show()
					$Animation6.play()
					approved = false
					sectionnotdone = true
	if part6:
		if currentframe == 5 or currentframe == 6:
			if sectionnotdone:
				$"6Right".show()
				if Input.is_action_just_pressed("Right"):
					$"6Right".hide()
					approved = true
					sectionnotdone = false
					
					await $Animation6.animation_finished
					part6 = false
					part7 = true
					currentframe = 0
					$Animation7.show()
					$Animation7.play()
					approved = false
					sectionnotdone = true
	if part7:
		if currentframe == 6 or currentframe == 7 or currentframe == 8:
			if sectionnotdone:
				$"7Up".show()
				if Input.is_action_just_pressed("Up"):
					$"7Up".hide()
					approved = true
					sectionnotdone = false
					
					await $Animation7.animation_finished
					part7 = false
					part8 = true
					currentframe = 0
					$Animation8.show()
					$Animation8.play()
					approved = false
					sectionnotdone = true
	if part8:
		if currentframe == 6 or currentframe == 7 or currentframe == 8:
			if sectionnotdone:
				$"8Down".show()
				if Input.is_action_just_pressed("Down"):
					$"8Down".hide()
					approved = true
					sectionnotdone = false
					
					await $Animation8.animation_finished
					part8 = false
					part9 = true
					currentframe = 0
					$Animation9.show()
					$Animation9.play()
					approved = false
					sectionnotdone = true
	if part9:
		if currentframe == 4 or currentframe == 5 or currentframe == 6:
			if sectionnotdone:
				if nineupdead:
					$"9Right".hide()
				else:
					$"9Up".show()
				if ninerightdead:
					$"9Right".hide()
				else:
					$"9Right".show()
				if Input.is_action_just_pressed("Up"):
					if nineupdead:
						pass
					else:
						$"9Up".hide()
						ninemoves += 1
						nineupdead = true
				if Input.is_action_just_pressed("Right"):
					if ninerightdead:
						pass
					else:
						$"9Right".hide()
						ninemoves += 1
						ninerightdead = true
				if ninemoves >= 2:
					approved = true
					sectionnotdone = false
					
					await $Animation9.animation_finished
					part9 = false
					part10 = true
					currentframe = 0
					$Animation10.show()
					$Animation10.play()
					approved = false
					sectionnotdone = true
	if part10:
		if currentframe == 3 or currentframe == 4 or currentframe == 5 or currentframe == 6:
			if sectionnotdone:
				if tenleftdead:
					$"10Left".hide()
				else:
					$"10Left".show()
				if tenupdead:
					$"10Up".hide()
				else:
					$"10Up".show()
				if tenrightdead:
					$"10Right".hide()
				else:
					$"10Right".show()
				if tendowndead:
					$"10Down".hide()
				else:
					$"10Down".show()
				if Input.is_action_just_pressed("Left"):
					if tenleftdead:
						pass
					else:
						$"10Left".hide()
						tenmoves += 1
						tenleftdead = true
				if Input.is_action_just_pressed("Up"):
					if tenupdead:
						pass
					else:
						$"10Up".hide()
						tenmoves += 1
						tenupdead = true
				if Input.is_action_just_pressed("Right"):
					if tenrightdead:
						pass
					else:
						$"10Right".hide()
						tenmoves += 1
						tenrightdead = true
				if Input.is_action_just_pressed("Down"):
					if tendowndead:
						pass
					else:
						$"10Down".hide()
						tenmoves += 1
						tendowndead = true
				if tenmoves >= 4:
					approved = true
					sectionnotdone = false
					
					await $Animation10.animation_finished
					part10 = false
					part11 = true
					currentframe = 0
					$"Shadow(loop)".stop()
					$Animation11.show()
					$Animation11.play()
					
					await $Animation11.animation_finished
					if is_inside_tree():
						get_tree().change_scene_to_file("res://lyx_wake_up.tscn")

var ninemoves := 0
var nineupdead := false
var ninerightdead := false

var tenmoves := 0
var tenleftdead := false
var tenupdead := false
var tenrightdead := false
var tendowndead := false

func _on_animation_frame_changed() -> void:
	currentframe += 1

func _on_animation_animation_finished() -> void:
	if approved:
		pass
	else:
		if is_inside_tree():
			get_tree().change_scene_to_file("res://qtf_death.tscn")

func _on_animation_2_frame_changed() -> void:
	currentframe += 1

func _on_animation_2_animation_finished() -> void:
	if approved:
		pass
	else:
		if is_inside_tree():
			get_tree().change_scene_to_file("res://qtf_death.tscn")

func _on_animation_3_frame_changed() -> void:
	currentframe += 1

func _on_animation_3_animation_finished() -> void:
	if approved:
		pass
	else:
		if is_inside_tree():
			get_tree().change_scene_to_file("res://qtf_death.tscn")

func _on_animation_4_frame_changed() -> void:
	currentframe += 1

func _on_animation_4_animation_finished() -> void:
	if approved:
		pass
	else:
		if is_inside_tree():
			get_tree().change_scene_to_file("res://qtf_death.tscn")

func _on_animation_5_frame_changed() -> void:
	currentframe += 1

func _on_animation_5_animation_finished() -> void:
	if approved:
		pass
	else:
		if is_inside_tree():
			get_tree().change_scene_to_file("res://qtf_death.tscn")

func _on_animation_6_frame_changed() -> void:
	currentframe += 1

func _on_animation_6_animation_finished() -> void:
	if approved:
		pass
	else:
		if is_inside_tree():
			get_tree().change_scene_to_file("res://qtf_death.tscn")

func _on_animation_7_frame_changed() -> void:
	currentframe += 1

func _on_animation_7_animation_finished() -> void:
	if approved:
		pass
	else:
		if is_inside_tree():
			get_tree().change_scene_to_file("res://qtf_death.tscn")

func _on_animation_8_frame_changed() -> void:
	currentframe += 1

func _on_animation_8_animation_finished() -> void:
	if approved:
		pass
	else:
		if is_inside_tree():
			get_tree().change_scene_to_file("res://qtf_death.tscn")

func _on_animation_9_frame_changed() -> void:
	currentframe += 1

func _on_animation_9_animation_finished() -> void:
	if approved:
		pass
	else:
		if is_inside_tree():
			get_tree().change_scene_to_file("res://qtf_death.tscn")

func _on_animation_10_frame_changed() -> void:
	currentframe += 1

func _on_animation_10_animation_finished() -> void:
	if approved:
		pass
	else:
		if is_inside_tree():
			get_tree().change_scene_to_file("res://qtf_death.tscn")

func _on_animation_11_frame_changed() -> void:
	currentframe += 1

func _on_animation_11_animation_finished() -> void:
	if approved:
		pass
	else:
		if is_inside_tree():
			get_tree().change_scene_to_file("res://qtf_death.tscn")
