extends Area2D

var inside := false
var myturn := false
var health := 100
var venomkingdead := false
var death := 0

signal waityourturn
signal youturn
signal venomkingturnover
signal venomkingisdead
signal victory

func _ready():
	connect("mouse_entered", Callable(self, "_on_mouse_entered"))
	connect("mouse_exited", Callable(self, "_on_mouse_exited"))
	$VenomKingIdle.play()

func _on_mouse_entered():
	inside = true

func _on_mouse_exited():
	inside = false

var selectable := true

func _process(_delta):
	if choosestrike:
		if venomkingdead:
			pass
		elif inside:
			$VenomKingChoose.show()
		else:
			$VenomKingChoose.hide()
		if Input.is_action_just_pressed("Interact") and inside and selectable:
			emit_signal("strikevenomkingchosen")
			choosestrike = false
			$VenomKingChoose.hide()
	if chooserip:
		if venomkingdead:
			pass
		elif inside:
			$VenomKingChoose.show()
		else:
			$VenomKingChoose.hide()
		if Input.is_action_just_pressed("Interact") and inside and selectable:
			emit_signal("ripvenomkingchosen")
			chooserip = false
			$VenomKingChoose.hide()
	if chooserush:
		if venomkingdead:
			pass
		elif inside:
			$VenomKingChoose.show()
		else:
			$VenomKingChoose.hide()
		if Input.is_action_just_pressed("Interact") and inside and selectable:
			emit_signal("rushvenomkingchosen")
			chooserush = false
			$VenomKingChoose.hide()
	
	elif Input.is_action_just_pressed("Interact") and inside and myturn:
		if $VenomKingInfo.visible:
			$VenomKingInfo.hide()
			emit_signal("youturn")
		else:
			$VenomKingInfo.show()
			emit_signal("waityourturn")
	else:
		pass
	
	if venomkingdead:
		pass
	else:
		if health >= 99:
			$VenomKingHealthBar.play("100")
		if health >= 89 and health <= 99:
			$VenomKingHealthBar.play("90")
		if health >= 79 and health <= 89:
			$VenomKingHealthBar.play("80")
		if health >= 69 and health <= 79:
			$VenomKingHealthBar.play("70")
		if health >= 59 and health <= 69:
			$VenomKingHealthBar.play("60")
		if health >= 49 and health <= 59:
			$VenomKingHealthBar.play("50")
		if health >= 39 and health <= 49:
			$VenomKingHealthBar.play("40")
		if health >= 29 and health <= 39:
			$VenomKingHealthBar.play("30")
		if health >= 19 and health <= 29:
			$VenomKingHealthBar.play("20")
		if health >= 9 and health <= 19:
			$VenomKingHealthBar.play("10")
		if health <= 9:
			$VenomKingHealthBar.play("0")
			death_count()
			venomkingdead = true
			emit_signal("venomkingisdead")
			$VenomKingIdle.hide()
			$VenomKingIdle.stop()
			$VenomKingDeath.show()
			$VenomKingDeath.play()
			selectable = false
	
	if death >= 3:
		emit_signal("victory")

func death_count():
	death += 1
	print(death)

func _on_spells_showidle() -> void:
	$VenomKingIdle.show()
	myturn = true
func _on_spells_hideidle() -> void:
	$VenomKingIdle.hide()
	myturn = false

func _on_levri_waityourturn() -> void: 
	myturn = false
func _on_levri_youturn() -> void:
	myturn = true
func _on_lyx_waityourturn() -> void:
	myturn = false
func _on_lyx_youturn() -> void:
	myturn = true
func _on_goopy_waityourturn() -> void:
	myturn = false
func _on_goopy_youturn() -> void:
	myturn = true
func _on_goober_waityourturn() -> void:
	myturn = false
func _on_goober_youturn() -> void:
	myturn = true


# VenomKing's stuff

signal impulsivelyx
signal impulsivelevri
signal calculatedlyx
signal calculatedlevri
signal silent
signal bribery

signal venomkingshielddown

var venomkingshield := false

func _on_venomkingshielddown() -> void:
	venomkingshield = false

func _on_turns_venomkingshieldoff() -> void:
	venomkingshield = false

func _on_turns_venom_king_turn() -> void:
	roll_for_moves()

var alreadyusedshield := false

func roll_for_moves():
	var random_float = randf()
	
	if random_float < 0.16:
		if lyxdead:
			roll_for_moves()
		else:
			emit_signal("impulsivelyx")
	elif random_float < 0.32:
		emit_signal("impulsivelevri")
	elif random_float < 0.48:
		if lyxdead:
			roll_for_moves()
		else:
			emit_signal("calculatedlyx")
	elif random_float < 0.64:
		emit_signal("calculatedlevri")
	elif random_float < 0.80:
		if alreadyusedshield:
			alreadyusedshield = false
			roll_for_moves()
		else:
			emit_signal("silent")
			alreadyusedshield = true
	elif random_float < 0.96:
		if health > 90:
			roll_for_moves()
		else:
			emit_signal("bribery")
	else:
		roll_for_moves()

func _on_spells_impulsivelyx_over() -> void:
	if statuseffect:
		pass
	else:
		emit_signal("venomkingturnover")
func _on_spells_impulsivelevri_over() -> void:
	if statuseffect:
		pass
	else:
		emit_signal("venomkingturnover")
func _on_spells_calculatedlyx_over() -> void:
	if statuseffect:
		pass
	else:
		emit_signal("venomkingturnover")
func _on_spells_calculatedlevri_over() -> void:
	if statuseffect:
		pass
	else:
		emit_signal("venomkingturnover")
func _on_spells_silent_over() -> void:
	if statuseffect:
		pass
	else:
		emit_signal("venomkingturnover")
	venomkingshield = true
func _on_spells_bribery_over() -> void:
	if statuseffect:
		pass
	else:
		emit_signal("venomkingturnover")
	if health >= 90:
		health += 10
	else:
		health += 20

# Levri stuff

signal strikevenomkingchosen
signal ripvenomkingchosen
signal rushvenomkingchosen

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

func _on_spells_strikevenomking_over() -> void:
	if venomkingshield:
		venomkingshield = false
		emit_signal("venomkingshielddown")
		if doubledamage:
			health -= 30
		else:
			health -= 10
	elif doubledamage:
		health -= 40
	else:
		health -= 20
		print(health)

func _on_spells_ripvenomking_over() -> void:
	if venomkingshield:
		venomkingshield = false
		emit_signal("venomkingshielddown")
		if doubledamage:
			health -= 10
		else:
			pass
	elif doubledamage:
		health -= 20
	else:
		health -= 10
		print(health)

func _on_spells_venomkingburnstatusover() -> void:
	if venomkingshield:
		venomkingshield = false
		emit_signal("venomkingshielddown")
		emit_signal("venomkingturnover")
		statuseffect = false
	else:
		health -= 10
		print(health)
		statuseffect = false
		emit_signal("venomkingturnover")

func _on_spells_rushvenomking_over() -> void:
	rush_damage()

func rush_damage():
	var random_float = randf()
	
	if random_float < 0.25:
		if venomkingshield:
			venomkingshield = false
			emit_signal("venomkingshielddown")
			if doubledamage:
				health -= 10
				print(health)
			else:
				pass
		elif doubledamage:
			health -= 20
		else:
			health -= 10
			print(health)
	elif random_float < 0.50:
		if venomkingshield:
			venomkingshield = false
			emit_signal("venomkingshielddown")
			if doubledamage:
				health -= 30
				print(health)
			else:
				health -= 10
				print(health)
		elif doubledamage:
			health -= 40
		else:
			health -= 20
			print(health)
	elif random_float < 0.75:
		if venomkingshield:
			venomkingshield = false
			emit_signal("venomkingshielddown")
			if doubledamage:
				health -= 50
				print(health)
			else:
				health -= 20
				print(health)
		elif doubledamage:
			health -= 60
		else:
			health -= 30
			print(health)
	else:
		if venomkingshield:
			venomkingshield = false
			emit_signal("venomkingshielddown")
			if doubledamage:
				health -= 70
				print(health)
			else:
				health -= 30
				print(health)
		elif doubledamage:
			health -= 80
		else:
			health -= 40
			print(health)

# Lyx stuff

var lyxdead := false

func _on_lyx_lyxisdead() -> void:
	lyxdead = true

# Enemy stuff here

func _on_goopy_strikegoopychosen() -> void:
	choosestrike = false
func _on_goopy_ripgoopychosen() -> void:
	chooserip = false
func _on_goopy_rushgoopychosen() -> void:
	chooserush = false

func _on_goober_strikegooberchosen() -> void:
	choosestrike = false
func _on_goober_ripgooberchosen() -> void:
	chooserip = false
func _on_goober_rushgooberchosen() -> void:
	chooserush = false


func _on_goopy_goopyisdead() -> void:
	death_count()
func _on_goober_gooberisdead() -> void:
	death_count()

var statuseffect := false
func _on_turns_venomkingburnstatus() -> void:
	statuseffect = true


func _on_arena_3_start() -> void:
	myturn = true


func _on_menu_cease() -> void:
	myturn = false

func _on_menu_uncease() -> void:
	myturn = true
