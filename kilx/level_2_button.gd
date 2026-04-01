extends Area2D

var shown := false
var inside := false

func _on_button_levelselect() -> void:
	self.show()
	shown = true

func _on_mouse_entered() -> void:
	if shown:
		$Sprite2D.show()
		inside = true

func _on_mouse_exited() -> void:
	if shown:
		$Sprite2D.hide()
		inside = false

func _process(_delta):
	if shown and inside and Input.is_action_just_pressed("Interact"):
		$Sprite2D2.show()
		$FadeToBlack.show()
		$FadeToBlack.play()
		await $FadeToBlack.animation_finished
		if is_inside_tree():
			get_tree().change_scene_to_file("res://arena_2.tscn")

func _on_back_levelselectoff() -> void:
	self.hide()
	shown = false
