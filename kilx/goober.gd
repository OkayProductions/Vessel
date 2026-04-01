extends Area2D

var inside := false
var myturn := false
var health := 100
var gooberdead := false

signal waityourturn
signal youturn
signal gooberturnover
signal gooberisdead

func _ready():
	connect("mouse_entered", Callable(self, "_on_mouse_entered"))
	connect("mouse_exited", Callable(self, "_on_mouse_exited"))
	$GooberIdle.play()

func _on_mouse_entered():
	inside = true

func _on_mouse_exited():
	inside = false

var selectable := true

func _process(_delta):
	if choosestrike:
		if gooberdead:
			pass
		elif inside:
			$GooberChoose.show()
		else:
			$GooberChoose.hide()
		if Input.is_action_just_pressed("Interact") and inside and selectable:
			emit_signal("strikegooberchosen")
			choosestrike = false
			$GooberChoose.hide()
	if chooserip:
		if gooberdead:
			pass
		elif inside:
			$GooberChoose.show()
		else:
			$GooberChoose.hide()
		if Input.is_action_just_pressed("Interact") and inside and selectable:
			emit_signal("ripgooberchosen")
			chooserip = false
			$GooberChoose.hide()
	if chooserush:
		if gooberdead:
			pass
		elif inside:
			$GooberChoose.show()
		else:
			$GooberChoose.hide()
		if Input.is_action_just_pressed("Interact") and inside and selectable:
			emit_signal("rushgooberchosen")
			chooserush = false
			$GooberChoose.hide()
	
	elif Input.is_action_just_pressed("Interact") and inside and myturn:
		if $GooberInfo.visible:
			$GooberInfo.hide()
			emit_signal("youturn")
		else:
			$GooberInfo.show()
			emit_signal("waityourturn")
	else:
		pass
	
	if gooberdead:
		pass
	else:
		if health >= 99:
			$GooberHealthBar.play("100")
		if health >= 89 and health <= 99:
			$GooberHealthBar.play("90")
		if health >= 79 and health <= 89:
			$GooberHealthBar.play("80")
		if health >= 69 and health <= 79:
			$GooberHealthBar.play("70")
		if health >= 59 and health <= 69:
			$GooberHealthBar.play("60")
		if health >= 49 and health <= 59:
			$GooberHealthBar.play("50")
		if health >= 39 and health <= 49:
			$GooberHealthBar.play("40")
		if health >= 29 and health <= 39:
			$GooberHealthBar.play("30")
		if health >= 19 and health <= 29:
			$GooberHealthBar.play("20")
		if health >= 9 and health <= 19:
			$GooberHealthBar.play("10")
		if health <= 9:
			$GooberHealthBar.play("0")
			gooberdead = true
			emit_signal("gooberisdead")
			$GooberIdle.hide()
			$GooberIdle.stop()
			$GooberDeath.show()
			$GooberDeath.play()
			selectable = false

func _on_spells_showidle() -> void:
	$GooberIdle.show()
	myturn = true
func _on_spells_hideidle() -> void:
	$GooberIdle.hide()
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
func _on_goopy_waityourturn() -> void:
	myturn = false
func _on_goopy_youturn() -> void:
	myturn = true

# Goopy's stuff

signal mouthlyx
signal mouthlevri
signal coingoober

signal goobershielddown

var goobershield := false

func _on_goobershielddown() -> void:
	goobershield = false

func _on_turns_goobershieldoff() -> void:
	goobershield = false

var alreadyusedshield := false

func _on_turns_goober_turn() -> void:
	roll_for_moves()

func roll_for_moves():
	var random_float = randf()
	
	if random_float < 0.33:
		if lyxdead:
			roll_for_moves()
		else:
			emit_signal("mouthlyx")
	elif random_float < 0.66:
		emit_signal("mouthlevri")
	elif random_float < 0.99:
		if alreadyusedshield:
			alreadyusedshield = false
			roll_for_moves()
		else:
			emit_signal("coingoober")
			alreadyusedshield = true
	else:
		roll_for_moves()

func _on_spells_mouthlyx_over() -> void:
	if statuseffect:
		pass
	else:
		emit_signal("gooberturnover")
func _on_spells_mouthlevri_over() -> void:
	if statuseffect:
		pass
	else:
		emit_signal("gooberturnover")
func _on_spells_coingoober_over() -> void:
	if statuseffect:
		pass
	else:
		emit_signal("gooberturnover")
	goobershield = true

# Levri stuff

signal strikegooberchosen
signal ripgooberchosen
signal rushgooberchosen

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

func _on_spells_strikegoober_over() -> void:
	if goobershield:
		goobershield = false
		emit_signal("goobershielddown")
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

func _on_spells_ripgoober_over() -> void:
	if goobershield:
		goobershield = false
		emit_signal("goobershielddown")
		if doubledamage:
			health -= 10
			print("goober was hit by rip")
			if_venomkingshield()
		else:
			pass
	elif doubledamage:
		health -= 20
		if_venomkingshield()
		print("goober was hit by rip")
	else:
		health -= 10
		if_venomkingshield()
		print("goober was hit by rip")

func _on_spells_gooberburnstatusover() -> void:
	if goobershield:
		goobershield = false
		if_venomkingshield()
		statuseffect = false
		emit_signal("goobershielddown")
		emit_signal("gooberturnover")
	else:
		health -= 10
		if_venomkingshield()
		statuseffect = false
		emit_signal("gooberturnover")

func _on_spells_rushgoober_over() -> void:
	rush_damage()

func rush_damage():
	var random_float = randf()
	
	if random_float < 0.25:
		if goobershield:
			goobershield = false
			emit_signal("goobershielddown")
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
		if goobershield:
			goobershield = false
			emit_signal("goobershielddown")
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
		if goobershield:
			goobershield = false
			emit_signal("goobershielddown")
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
		if goobershield:
			goobershield = false
			emit_signal("goobershielddown")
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

func _on_goopy_strikegoopychosen() -> void:
	choosestrike = false
func _on_goopy_ripgoopychosen() -> void:
	chooserip = false
func _on_goopy_rushgoopychosen() -> void:
	chooserush = false


var venomkingshield := false

func _on_spells_silent_over() -> void:
	venomkingshield = true

func if_venomkingshield():
	if venomkingshield:
		if health > 100:
			venomkingshield = false
		else:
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
func _on_turns_gooberburnstatus() -> void:
	statuseffect = true


func _on_arena_3_start() -> void:
	myturn = true


func _on_menu_cease() -> void:
	myturn = false

func _on_menu_uncease() -> void:
	myturn = true
