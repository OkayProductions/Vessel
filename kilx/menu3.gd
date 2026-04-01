extends Node2D

signal cease
signal uncease

var shown := false
var insidecontinue := false
var insiderestart := false
var insideexit := false

func _process(_delta):
	if Input.is_action_just_pressed("Escape"):
		if shown:
			self.hide()
			shown = false
			emit_signal("uncease")
		else:
			self.show()
			shown = true
			emit_signal("cease")
	if insidecontinue:
		if Input.is_action_just_pressed("Interact"):
			self.hide()
			shown = false
			emit_signal("uncease")
	if insiderestart:
		if Input.is_action_just_pressed("Interact"):
			print("you clicked")
			$LoadingScreen.show()
			if is_inside_tree():
				get_tree().change_scene_to_file("res://arena_3_reset.tscn")
				print("it switched scenes")
	if insideexit:
		if Input.is_action_just_pressed("Interact"):
			if is_inside_tree():
				get_tree().change_scene_to_file("res://menu.tscn")

func _on_continue_mouse_entered() -> void:
	if shown:
		$ContinueSprite.show()
		$ContinueSprite.play("default")
		insidecontinue = true

func _on_continue_mouse_exited() -> void:
	$ContinueSprite.hide()
	insidecontinue = false


func _on_restart_mouse_entered() -> void:
	if shown:
		$RestartSprite.show()
		$RestartSprite.play("default")
		insiderestart = true

func _on_restart_mouse_exited() -> void:
	$RestartSprite.hide()
	insiderestart = false


func _on_exit_mouse_entered() -> void:
	if shown:
		$ExitSprite.show()
		$ExitSprite.play("default")
		insideexit = true

func _on_exit_mouse_exited() -> void:
	$ExitSprite.hide()
	insideexit = false
