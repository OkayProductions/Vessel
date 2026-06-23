extends Node2D

var songfinished := false
func _ready():
	$Weighed.play()
func _process(_delta):
	if songfinished:
		$Weighed.play()
	else:
		pass
func _on_weighed_finished() -> void:
	songfinished = true
