extends Node2D

var frame := 0
var start := false

func _ready():
	$Versus.play()
	await $Versus.animation_finished
	$Black.show()
	
	$Skip2.show()
	$AnimatedSprite2D.show()
	$AnimatedSprite2D.play()
	await $AnimatedSprite2D.animation_finished
	$AnimatedSprite2D.hide()
	
	$Okay.show()
	$Okay.play()
	$AnimatedSprite2D2.show()
	start = true

var ignore := false
var finalframe := false

func _process(_delta):
	if start:
		$Continue.show()
		if Input.is_action_pressed("Interact"):
			$AnimatedSprite2D2.play()
			start = false
	if frame == 1:
		if ignore:
			pass
		else:
			$AnimatedSprite2D2.pause()
			if Input.is_action_pressed("Interact"):
				ignore = true
				$AnimatedSprite2D2.play()
				await $AnimatedSprite2D2.animation_finished
				finalframe = true
				ignore = false
	if finalframe:
		if ignore:
			pass
		else:
			$AnimatedSprite2D2.pause()
			if Input.is_action_pressed("Interact"):
				ignore = true
				$AnimatedSprite2D2.hide()
				$Okay.hide()
				$Continue.hide()
				$AnimatedSprite2D3.show()
				$AnimatedSprite2D3.play()

func _on_animated_sprite_2d_2_frame_changed() -> void:
	frame += 1

func _on_animated_sprite_2d_3_animation_finished() -> void:
	if is_inside_tree():
				get_tree().change_scene_to_file("res://arena_2.tscn")
