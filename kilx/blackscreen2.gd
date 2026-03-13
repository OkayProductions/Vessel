extends Sprite2D

func _on_enemy_enemydeath() -> void:
	self.show()
	$"Insert Enemy Attack Pose/FlameClawDeathFlash".play()
	$"Vortex ded/FlameClawDeathFlash".play()
	
	await $"Insert Enemy Attack Pose/FlameClawDeathFlash".animation_finished
	if is_inside_tree():
		get_tree().change_scene_to_file("res://arena_1_win.tscn")
