extends Area2D

var songfinished := false
func _on_void_finished() -> void:
	songfinished = true

signal lyxdone

func _ready():
	$AnimatedSprite2D.play()
	$Void.play()

func _on_body_entered(_body: Node2D) -> void:
	emit_signal("lyxdone")
	$"Staff Pick Up".show()
	$"Staff Pick Up".play("default")
	await $"Staff Pick Up".animation_finished
	$Timer.start()

func _on_timer_timeout() -> void:
	$Label.show()
	clickone = true

var clickone := false
var clicktwo := false
var clickthree := false

func _process(_delta):
	if songfinished:
		$Void.play()
	
	if clickone:
		if Input.is_action_pressed("Interact"):
			clickone = false
			$"Staff Pick Up".play("new_animation")
			await $"Staff Pick Up".animation_finished
			clicktwo = true
	if clicktwo:
		if Input.is_action_pressed("Interact"):
			clicktwo = false
			$Label.hide()
			$"Staff Pick Up".play("new_animation_1")
			await $"Staff Pick Up".animation_finished
			clickthree = true
	if clickthree:
		$Void.stop()
		$Sprite2D.show()
		if Input.is_action_pressed("Interact"):
			if is_inside_tree():
				get_tree().change_scene_to_file("res://quick_time_fight.tscn")
