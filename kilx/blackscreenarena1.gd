extends Sprite2D


func _on_flame_claw_flameclawdeath() -> void:
	$Fire.stop()
	self.show()
	$FlameClawDead/FlameClawDeathFlash.play()
	
	await $FlameClawDead/FlameClawDeathFlash.animation_finished
	if is_inside_tree():
		get_tree().change_scene_to_file("res://arena_1_win.tscn")


func _on_blackscreen_levri_firestop() -> void:
	$Fire.stop()
