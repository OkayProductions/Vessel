extends Sprite2D

var songfinished := false
func _ready():
	$Fire.play()
func _process(_delta):
	if songfinished:
		$Fire.play()
	else:
		pass
func _on_fire_finished() -> void:
	songfinished = true

func _on_flame_claw_flameclawdeath() -> void:
	songfinished = false
	$Fire.stop()
	self.show()
	$FlameClawDead/FlameClawDeathFlash.play()
	
	await $FlameClawDead/FlameClawDeathFlash.animation_finished
	if is_inside_tree():
		get_tree().change_scene_to_file("res://arena_1_win.tscn")

func _on_blackscreen_levri_firestop() -> void:
	$Fire.stop()
	songfinished = false
