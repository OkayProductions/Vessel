extends Node2D

var inside1 := false
var inside2 := false
var inside3 := false
var inside4 := false
var inside5 := false
var insideback := false

func _on__mouse_entered() -> void:
	inside1 = true
func _on__mouse_exited() -> void:
	inside1 = false

func _on__mouse_2_entered() -> void:
	inside2 = true
func _on__mouse_2_exited() -> void:
	inside2 = false

func _on__mouse3_entered() -> void:
	inside3 = true
func _on__mouse3_exited() -> void:
	inside3 = false

func _on__mouse4_entered() -> void:
	inside4 = true
func _on__mouse4_exited() -> void:
	inside4 = false

func _on__mouse5_entered() -> void:
	inside5 = true
func _on__mouse5_exited() -> void:
	inside5 = false

func _on_back_mouse_entered() -> void:
	insideback = true
func _on_back_mouse_exited() -> void:
	insideback = false

func _process(_delta):
	if inside1:
		$Lvl1.show()
		if Input.is_action_just_pressed("Interact"):
			$FadeToBlack.show()
			$FadeToBlack.play()
			await $FadeToBlack.animation_finished
			if is_inside_tree():
				get_tree().change_scene_to_file("res://arena_1.tscn")
	else:
		$Lvl1.hide()
	if inside2:
		$Lvl2.show()
		if Input.is_action_just_pressed("Interact"):
			$FadeToBlack.show()
			$FadeToBlack.play()
			await $FadeToBlack.animation_finished
			if is_inside_tree():
				get_tree().change_scene_to_file("res://arena_2.tscn")
	else:
		$Lvl2.hide()
	if inside3:
		$Lvl3.show()
		if Input.is_action_just_pressed("Interact"):
			$FadeToBlack.show()
			$FadeToBlack.play()
			await $FadeToBlack.animation_finished
			if is_inside_tree():
				get_tree().change_scene_to_file("res://arena_3.tscn")
	else:
		$Lvl3.hide()
	if inside4:
		$Lvl4.show()
		if Input.is_action_just_pressed("Interact"):
			$FadeToBlack.show()
			$FadeToBlack.play()
			await $FadeToBlack.animation_finished
			if is_inside_tree():
				get_tree().change_scene_to_file("res://arena_4.tscn")
	else:
		$Lvl4.hide()
	if inside5:
		$Lvl5.show()
		if Input.is_action_just_pressed("Interact"):
			$FadeToBlack.show()
			$FadeToBlack.play()
			await $FadeToBlack.animation_finished
			if is_inside_tree():
				get_tree().change_scene_to_file("res://arena_5.tscn")
	else:
		$Lvl5.hide()
	if insideback:
		if Input.is_action_just_pressed("Interact"):
			$FadeToBlack.show()
			$FadeToBlack.play()
			await $FadeToBlack.animation_finished
			if is_inside_tree():
				get_tree().change_scene_to_file("res://menu.tscn")
