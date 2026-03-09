extends Sprite2D


func _on_flame_claw_flameclawdeath() -> void:
	self.show()
	$FlameClawDead/FlameClawDeathFlash.play()
	
	await $FlameClawDead/FlameClawDeathFlash.animation_finished
	if is_inside_tree():
		get_tree().change_scene_to_file("res://arena_1_win.tscn")
