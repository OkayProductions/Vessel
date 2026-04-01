extends Node2D

func _process(_delta):
	if is_inside_tree():
		get_tree().change_scene_to_file("res://arena_2.tscn")
