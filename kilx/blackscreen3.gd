extends Sprite2D

signal musicstop1

func _on_venom_king_victory() -> void:
	emit_signal("musicstop1")
	self.show()
	$"Insert Enemy Attack Pose/FlameClawDeathFlash".play()
	$"Sprite2D/FlameClawDeathFlash".play()
	$"Sprite2D2/FlameClawDeathFlash".play()
	
	await $"Insert Enemy Attack Pose/FlameClawDeathFlash".animation_finished
	if is_inside_tree():
		get_tree().change_scene_to_file("res://arena_3_win.tscn")
