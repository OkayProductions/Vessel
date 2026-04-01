extends Sprite2D

signal firestop

func _on_levri_levrideath() -> void:
	emit_signal("firestop")
	self.show()
	$FlameClawDead/FlameClawDeathFlash.play()
	
	await $FlameClawDead/FlameClawDeathFlash.animation_finished
	if is_inside_tree():
		get_tree().change_scene_to_file("res://arena_1_loss.tscn")
