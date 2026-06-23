extends Sprite2D

@export var speed = 0.27
var move := false
signal end

func _process(_delta):
	if move:
		position.y -= speed
	if position.y <= -2258.0:
		speed = 0
		emit_signal("end")

func _on_credits_move() -> void:
	move = true
