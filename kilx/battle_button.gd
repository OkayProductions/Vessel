extends Area2D

var inside := false

var no_warning := false

func _ready():
	connect("mouse_entered", Callable(self, "_on_mouse_entered"))
	connect("mouse_exited", Callable(self, "_on_mouse_exited"))

func _on_mouse_entered():
	inside = true

func _on_mouse_exited():
	inside = false

func _process(_delta):
	if Input.is_action_just_pressed("Interact") and inside:
		if no_warning:
			pass
		else:
			$Warning.show()
			$"Button Timer".start()

func _on_character_select_permissiongranted() -> void:
	if Input.is_action_just_pressed("Interact") and inside:
		no_warning = true
		$"Battle Press".show()
		$"Warning Timer".start()

func _on_button_timer_timeout() -> void:
	$Warning.hide()

func _on_warning_timer_timeout() -> void:
	$"Battle Press".hide()
	$BlackFade.show()
	$BlackFade.play()
	
	await $BlackFade.animation_finished
	if is_inside_tree():
		get_tree().change_scene_to_file("res://tutorial.tscn")
