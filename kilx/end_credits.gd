extends Node2D

signal move

func _ready():
	$Fadefromblack.play()
	await $Fadefromblack.animation_finished
	$Fadefromblack.hide()
	$Timer.start()

func _on_sprite_2d_end() -> void:
	if end:
		$Fadetoblack.show()
		$Fadetoblack.play()
		await $Fadetoblack.animation_finished
		if is_inside_tree():
			get_tree().change_scene_to_file("res://menu.tscn")


func _on_timer_timeout() -> void:
	emit_signal("move")

var end := false
func _on_us_quietly_finished() -> void:
	end = true
