extends Sprite2D

signal musicstop1

func _on_ptsd_ptsddeath() -> void:
	emit_signal("musicstop1")
	self.show()
	$"Insert Enemy Attack Pose/FlameClawDeathFlash".play()
	$"Vortex ded/FlameClawDeathFlash".play()
	
	await $"Insert Enemy Attack Pose/FlameClawDeathFlash".animation_finished
	if is_inside_tree():
		get_tree().change_scene_to_file("res://arena_2_win.tscn")
