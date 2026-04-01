extends AnimatedSprite2D

var phrase := false

func roll():
	var random_float = randf()
	
	if random_float < 0.25:
		pass
	elif random_float < 0.50:
		pass
	elif random_float < 0.75:
		pass
	else:
		phrase = true
