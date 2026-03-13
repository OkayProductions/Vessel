extends Sprite2D

func _on_ptsd_ptsddeath() -> void:
	self.show()
	$"Insert Enemy Attack Pose/FlameClawDeathFlash".play()
	$"Vortex ded/FlameClawDeathFlash".play()
	
	await $"Insert Enemy Attack Pose/FlameClawDeathFlash".animation_finished
	if is_inside_tree():
		get_tree().change_scene_to_file("res://arena_2_win.tscn")
