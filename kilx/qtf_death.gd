extends Node2D

var again := false

func _on_timer_2_timeout() -> void:
	choose_phrase()

func choose_phrase():
	var random_float = randf()
	
	if random_float < 0.19:
		$Wield.show()
	elif random_float < 0.38:
		$Wake.show()
	elif random_float < 0.57:
		$Hurt.show()
	elif random_float < 0.76:
		$Ironic.show()
	elif random_float < 0.95:
		$Live.show()
	elif random_float < 0.99:
		choose_phrase()
	else:
		$Again.show()
		again = true

func _on_timer_timeout() -> void:
	if again:
		if is_inside_tree():
			get_tree().change_scene_to_file("res://quick_time_fight.tscn")
	else:
		$Restart.show()

func _process(_delta):
	if Input.is_action_just_pressed("Interact"):
		if is_inside_tree():
			get_tree().change_scene_to_file("res://quick_time_fight.tscn")
