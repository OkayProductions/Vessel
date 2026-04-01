extends Area2D

var inside := false
var myturn := false
var health := 100
var goopydead := false

signal waityourturn
signal youturn
signal goopyturnover
signal goopyisdead

func _ready():
	connect("mouse_entered", Callable(self, "_on_mouse_entered"))
	connect("mouse_exited", Callable(self, "_on_mouse_exited"))
	$GoopyIdle.play()

func _on_mouse_entered():
	inside = true

func _on_mouse_exited():
	inside = false

var selectable := true

func _process(_delta):
	if choosestrike:
		if goopydead:
			pass
		elif inside:
			$GoopyChoose.show()
		else:
			$GoopyChoose.hide()
		if Input.is_action_just_pressed("Interact") and inside and selectable:
			emit_signal("strikegoopychosen")
			choosestrike = false
			$GoopyChoose.hide()
	if chooserip:
		if goopydead:
			pass
		elif inside:
			$GoopyChoose.show()
		else:
			$GoopyChoose.hide()
		if Input.is_action_just_pressed("Interact") and inside and selectable:
			emit_signal("ripgoopychosen")
			chooserip = false
			$GoopyChoose.hide()
	if chooserush:
		if goopydead:
			pass
		elif inside:
			$GoopyChoose.show()
		else:
			$GoopyChoose.hide()
		if Input.is_action_just_pressed("Interact") and inside and selectable:
			emit_signal("rushgoopychosen")
			chooserush = false
			$GoopyChoose.hide()
	
	elif Input.is_action_just_pressed("Interact") and inside and myturn:
		if $GoopyInfo.visible:
			$GoopyInfo.hide()
			emit_signal("youturn")
		else:
			$GoopyInfo.show()
			emit_signal("waityourturn")
	else:
		pass
	
	if goopydead:
		pass
	else:
		if health >= 99:
			$GoopyHealthBar.play("100")
		if health >= 89 and health <= 99:
			$GoopyHealthBar.play("90")
		if health >= 79 and health <= 89:
			$GoopyHealthBar.play("80")
		if health >= 69 and health <= 79:
			$GoopyHealthBar.play("70")
		if health >= 59 and health <= 69:
			$GoopyHealthBar.play("60")
		if health >= 49 and health <= 59:
			$GoopyHealthBar.play("50")
		if health >= 39 and health <= 49:
			$GoopyHealthBar.play("40")
		if health >= 29 and health <= 39:
			$GoopyHealthBar.play("30")
		if health >= 19 and health <= 29:
			$GoopyHealthBar.play("20")
		if health >= 9 and health <= 19:
			$GoopyHealthBar.play("10")
		if health <= 9:
			$GoopyHealthBar.play("0")
			goopydead = true
			emit_signal("goopyisdead")
			$GoopyIdle.hide()
			$GoopyIdle.stop()
			$GoopyDeath.show()
			$GoopyDeath.play()
			selectable = false

func _on_spells_showidle() -> void:
	$GoopyIdle.show()
	myturn = true
func _on_spells_hideidle() -> void:
	$GoopyIdle.hide()
	myturn = false

func _on_levri_waityourturn() -> void: 
	myturn = false
func _on_levri_youturn() -> void:
	myturn = true
func _on_lyx_waityourturn() -> void:
	myturn = false
func _on_lyx_youturn() -> void:
	myturn = true
func _on_venom_king_waityourturn() -> void:
	myturn = false
func _on_venom_king_youturn() -> void:
	myturn = true
func _on_goober_waityourturn() -> void:
	myturn = false
func _on_goober_youturn() -> void:
	myturn = true

# Goopy's stuff

signal handlyx
signal handlevri
signal coingoopy

signal goopyshielddown

var goopyshield := false

func _on_goopyshielddown() -> void:
	goopyshield = false

func _on_turns_goopyshieldoff() -> void:
	goopyshield = false

var alreadyusedshield := false

func _on_turns_goopy_turn() -> void:
	roll_for_moves()

func roll_for_moves():
	var random_float = randf()
	
	if random_float < 0.33:
		if lyxdead:
			roll_for_moves()
		else:
			emit_signal("handlyx")
	elif random_float < 0.66:
		emit_signal("handlevri")
	elif random_float < 0.99:
		if alreadyusedshield:
			alreadyusedshield = false
			roll_for_moves()
		else:
			emit_signal("coingoopy")
			alreadyusedshield = true
	else:
		roll_for_moves()

func _on_spells_handlyx_over() -> void:
	if statuseffect:
		pass
	else:
		emit_signal("goopyturnover")
func _on_spells_handlevri_over() -> void:
	if statuseffect:
		pass
	else:
		emit_signal("goopyturnover")
func _on_spells_coingoopy_over() -> void:
	if statuseffect:
		pass
	else:
		emit_signal("goopyturnover")
	goopyshield = true

# Levri stuff

signal strikegoopychosen
signal ripgoopychosen
signal rushgoopychosen

var choosestrike := false
var chooserip := false
var chooserush := false

func _on_spells_choosestrike() -> void:
	choosestrike = true
	myturn = false
func _on_spells_chooserip() -> void:
	chooserip = true
	myturn = false
func _on_spells_chooserush() -> void:
	chooserush = true
	myturn = false

var doubledamage := false
func _on_levri_infernosdesperationtrait() -> void:
	doubledamage = true
func _on_levri_idtraitstop() -> void:
	doubledamage = false

func _on_spells_strikegoopy_over() -> void:
	if goopyshield:
		goopyshield = false
		emit_signal("goopyshielddown")
		if doubledamage:
			health -= 30
			if venomkingshield:
				health += 10
				venomkingshield = false
			else:
				pass
		else:
			health -= 10
			if venomkingshield:
				health += 10
				venomkingshield = false
			else:
				pass
	elif doubledamage:
		health -= 40
		if venomkingshield:
			health += 10
			venomkingshield = false
		else:
			pass
	else:
		health -= 20
		if venomkingshield:
			health += 10
			venomkingshield = false
		else:
			pass

func _on_spells_ripgoopy_over() -> void:
	if goopyshield:
		goopyshield = false
		emit_signal("goopyshielddown")
		if doubledamage:
			health -= 10
			if venomkingshield:
				health += 10
				venomkingshield = false
			else:
				pass
		else:
			pass
	elif doubledamage:
		health -= 20
		if venomkingshield:
			health += 10
			venomkingshield = false
		else:
			pass
	else:
		health -= 10
		if venomkingshield:
			health += 10
			venomkingshield = false
		else:
			pass

func _on_spells_goopyburnstatusover() -> void:
	if goopyshield:
		if venomkingshield:
			venomkingshield = false
			goopyshield = false
			statuseffect = false
			emit_signal("goopyshielddown")
			emit_signal("goopyturnover")
		else:
			goopyshield = false
			statuseffect = false
			emit_signal("goopyshielddown")
			emit_signal("goopyturnover")
	elif venomkingshield:
		venomkingshield = false
		statuseffect = false
		emit_signal("goopyturnover")
	else:
		health -= 10
		print(health)
		statuseffect = false
		emit_signal("goopyturnover")

func _on_spells_rushgoopy_over() -> void:
	rush_damage()

func rush_damage():
	var random_float = randf()
	
	if random_float < 0.25:
		if goopyshield:
			goopyshield = false
			emit_signal("goopyshielddown")
			if doubledamage:
				health -= 10
				if_venomkingshield()
			else:
				pass
		elif doubledamage:
			health -= 20
			if_venomkingshield()
		else:
			health -= 10
			if_venomkingshield()
	elif random_float < 0.50:
		if goopyshield:
			goopyshield = false
			emit_signal("goopyshielddown")
			if doubledamage:
				health -= 30
				if_venomkingshield()
			else:
				health -= 10
				if_venomkingshield()
		elif doubledamage:
			health -= 40
			if_venomkingshield()
		else:
			health -= 20
			if_venomkingshield()
	elif random_float < 0.75:
		if goopyshield:
			goopyshield = false
			emit_signal("goopyshielddown")
			if doubledamage:
				health -= 50
				if_venomkingshield()
			else:
				health -= 20
				if_venomkingshield()
		elif doubledamage:
			health -= 60
			if_venomkingshield()
		else:
			health -= 30
			if_venomkingshield()
	else:
		if goopyshield:
			goopyshield = false
			emit_signal("goopyshielddown")
			if doubledamage:
				health -= 70
				if_venomkingshield()
			else:
				health -= 30
				if_venomkingshield()
		elif doubledamage:
			health -= 80
			if_venomkingshield()
		else:
			health -= 40
			if_venomkingshield()

# Lyx stuff

var lyxdead := false

func _on_lyx_lyxisdead() -> void:
	lyxdead = true

# Other enemy stuff

func _on_venom_king_strikevenomkingchosen() -> void:
	choosestrike = false
func _on_venom_king_ripvenomkingchosen() -> void:
	chooserip = false
func _on_venom_king_rushvenomkingchosen() -> void:
	chooserush = false

func _on_goober_strikegooberchosen() -> void:
	choosestrike = false
func _on_goober_ripgooberchosen() -> void:
	chooserip = false
func _on_goober_rushgooberchosen() -> void:
	chooserush = false

var venomkingshield := false

func _on_spells_silent_over() -> void:
	venomkingshield = true

func if_venomkingshield():
	if venomkingshield:
		health += 10
		venomkingshield = false
	else:
		pass

func _on_turns_venomkingshieldoff() -> void:
	venomkingshield = false

func _on_spells_bribery_over() -> void:
	if health >= 100:
		pass
	elif health >= 90:
		health += 10
	else:
		health += 20

var statuseffect := false
func _on_turns_goopyburnstatus() -> void:
	statuseffect = true


func _on_arena_3_start() -> void:
	myturn = true

func _on_menu_cease() -> void:
	myturn = false

func _on_menu_uncease() -> void:
	myturn = true
