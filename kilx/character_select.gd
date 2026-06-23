extends Node2D

var songfinished := false
func _on_choose_finished() -> void:
	songfinished = true
	
signal permissiongranted

func _ready():
	$"Select Lyx/LyxIdle".play()
	$"Select Levri/LevriIdle".play()
	$Choose.play()

func _on_left_arrow_next() -> void:
	if $"Select Levri".visible:
		$"Select Levri".hide()
		$"Select Lyx".show()
	elif $"Select Lyx".visible:
		$"Select Lyx".hide()
		$"Select Levri".show()

func _on_right_arrow_next() -> void:
	if $"Select Levri".visible:
		$"Select Levri".hide()
		$"Select Lyx".show()
	elif $"Select Lyx".visible:
		$"Select Lyx".hide()
		$"Select Levri".show()

func _on_select_levri_levri_pfp() -> void:
	$"Levri PFP".show()

func _on_select_lyx_lyx_pfp() -> void:
	$"Lyx PFP".show()

func _process(_delta):
	if songfinished:
		$Choose.play()
	if $"Levri PFP".visible and $"Lyx PFP".visible:
		emit_signal("permissiongranted")
