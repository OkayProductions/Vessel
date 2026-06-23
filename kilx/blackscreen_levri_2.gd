extends Sprite2D

signal musicstop2

func _on_levri_levrideath() -> void:
	emit_signal("musicstop2")
	self.show()
	$FlameClawDead/FlameClawDeathFlash.play()
	
	await $FlameClawDead/FlameClawDeathFlash.animation_finished
	if is_inside_tree():
		get_tree().change_scene_to_file("res://arena_2_loss.tscn")
