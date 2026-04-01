extends Area2D

var myturn := false
var death := 0

signal waityourturn
signal youturn
signal zapturnover
signal vortexturnover

signal ptsddeath

func _ready():
	$ZapIdle.play()
	$VortexIdle.play()

var zapinside := false
func _on_zap_collision_zapinside() -> void:
	zapinside = true
func _on_zap_collision_zapoutside() -> void:
	zapinside = false

var vortexinside := false
func _on_vortex_collision_vortexinside() -> void:
	vortexinside = true
func _on_vortex_collision_vortexoutside() -> void:
	vortexinside = false

func _process(_delta):
	if choose:
		if zapinside:
			$ZapChoose.show()
		else:
			$ZapChoose.hide()
		if Input.is_action_just_pressed("Interact") and zapinside:
			emit_signal("zapchosen")
			choose = false
			$ZapChoose.hide()
		if vortexinside:
			$VortexChoose.show()
		else:
			$VortexChoose.hide()
		if Input.is_action_just_pressed("Interact") and vortexinside:
			emit_signal("vortexchosen")
			choose = false
			$VortexChoose.hide()
	
	if chooserip:
		if zapinside:
			$ZapChoose.show()
		else:
			$ZapChoose.hide()
		if Input.is_action_just_pressed("Interact") and zapinside:
			emit_signal("ripzapchosen")
			chooserip = false
			$ZapChoose.hide()
		if vortexinside:
			$VortexChoose.show()
		else:
			$VortexChoose.hide()
		if Input.is_action_just_pressed("Interact") and vortexinside:
			emit_signal("ripvortexchosen")
			chooserip = false
			$VortexChoose.hide()
	
	if chooserush:
		if zapdead:
			pass
		else:
			if zapinside:
				$ZapChoose.show()
			else:
				$ZapChoose.hide()
			if Input.is_action_just_pressed("Interact") and zapinside:
					emit_signal("rushzapchosen")
					chooserush = false
					$ZapChoose.hide()
		if vortexdead:
			pass
		else:
			if vortexinside:
				$VortexChoose.show()
			else:
				$VortexChoose.hide()
			if Input.is_action_just_pressed("Interact") and vortexinside:
				emit_signal("rushvortexchosen")
				chooserush = false
				$VortexChoose.hide()
	
	elif Input.is_action_just_pressed("Interact") and zapinside and myturn and zapturn:
		if $ZapInfo.visible:
			$ZapInfo.hide()
			emit_signal("youturn")
			vortexturn = true
		else:
			$ZapInfo.show()
			emit_signal("waityourturn")
			vortexturn = false
	elif Input.is_action_just_pressed("Interact") and vortexinside and myturn and vortexturn:
		if $VortexInfo.visible:
			$VortexInfo.hide()
			emit_signal("youturn")
			zapturn = true
		else:
			$VortexInfo.show()
			emit_signal("waityourturn")
			zapturn = false
	else:
		pass
	
	if zapdead:
		pass
	else:
		if zaphealth >= 99:
			$ZapHealthBar.play("100")
		if zaphealth >= 89 and zaphealth <= 99:
			$ZapHealthBar.play("90")
		if zaphealth >= 79 and zaphealth <= 89:
			$ZapHealthBar.play("80")
		if zaphealth >= 69 and zaphealth <= 79:
			$ZapHealthBar.play("70")
		if zaphealth >= 59 and zaphealth <= 69:
			$ZapHealthBar.play("60")
		if zaphealth >= 49 and zaphealth <= 59:
			$ZapHealthBar.play("50")
		if zaphealth >= 39 and zaphealth <= 49:
			$ZapHealthBar.play("40")
		if zaphealth >= 29 and zaphealth <= 39:
			$ZapHealthBar.play("30")
		if zaphealth >= 19 and zaphealth <= 29:
			$ZapHealthBar.play("20")
		if zaphealth >= 9 and zaphealth <= 19:
			$ZapHealthBar.play("10")
		if zaphealth <= 9:
			$ZapHealthBar.play("0")
			death_count()
			zapdead = true
			emit_signal("zapisdead")
			$ZapIdle.hide()
			$ZapIdle.stop()
			$ZapDeath.show()
			$ZapDeath.play()
	
	if vortexdead:
		pass
	else:
		if vortexhealth >= 99:
			$VortexHealthBar.play("100")
		if vortexhealth >= 89 and vortexhealth <= 99:
			$VortexHealthBar.play("90")
		if vortexhealth >= 79 and vortexhealth <= 89:
			$VortexHealthBar.play("80")
		if vortexhealth >= 69 and vortexhealth <= 79:
			$VortexHealthBar.play("70")
		if vortexhealth >= 59 and vortexhealth <= 69:
			$VortexHealthBar.play("60")
		if vortexhealth >= 49 and vortexhealth <= 59:
			$VortexHealthBar.play("50")
		if vortexhealth >= 39 and vortexhealth <= 49:
			$VortexHealthBar.play("40")
		if vortexhealth >= 29 and vortexhealth <= 39:
			$VortexHealthBar.play("30")
		if vortexhealth >= 19 and vortexhealth <= 29:
			$VortexHealthBar.play("20")
		if vortexhealth >= 9 and vortexhealth <= 19:
			$VortexHealthBar.play("10")
		if vortexhealth <= 9:
			$VortexHealthBar.play("0")
			death_count()
			vortexdead = true
			emit_signal("vortexisdead")
			$VortexIdle.hide()
			$VortexIdle.stop()
			$VortexDeath.show()
			$VortexDeath.play()
	
	if death >= 2:
		emit_signal("ptsddeath")

var zapturn := true
var vortexturn := true

signal zapisdead
signal vortexisdead
var zapdead := false
var vortexdead := false
func death_count():
	death += 1
	print(death)

func _on_spells_showzapidle() -> void:
	$ZapIdle.show()
	myturn = true
func _on_spells_hidezapidle() -> void:
	$ZapIdle.hide()
	myturn = false
func _on_spells_showvortexidle() -> void:
	$VortexIdle.show()
	myturn = true
func _on_spells_hidevortexidle() -> void:
	$VortexIdle.hide()
	myturn = false
	$VortexIdle.hide()

func _on_levri_waityourturn() -> void: 
	myturn = false
func _on_levri_youturn() -> void:
	myturn = true
	zapturn = true
	vortexturn = true
func _on_lyx_waityourturn() -> void:
	myturn = false
func _on_lyx_youturn() -> void:
	myturn = true
	zapturn = true
	vortexturn = true

# Zap's moves
signal shocklyx
signal shocklevri
signal zapstatic
signal zaprevive

func _on_turns_zap_turn() -> void:
	roll_for_moves_zap()

func roll_for_moves_zap():
	var random_float = randf()
	
	if random_float < 0.25:
		if lyxdead:
			print("shocklyx")
			emit_signal("shocklyx")
		else:
			print("undecided")
			roll_for_moves_zap()
	elif random_float < 0.50:
		print("shocklevri")
		emit_signal("shocklevri")
	elif random_float < 0.75:
		if vortexdead:
			print("undecided")
			roll_for_moves_zap()
		elif zapalreadyusedshield:
			zapalreadyusedshield = false
			roll_for_moves_zap()
		else:
			print("static")
			emit_signal("zapstatic")
	else:
		if vortexdead:
			print("undecided")
			roll_for_moves_zap()
		elif vortexhealth <= 90:
			print("zaprevive")
			emit_signal("zaprevive")
		else:
			print("undecided")
			roll_for_moves_zap()

var zapalreadyusedshield := false
func _on_spells_shocklyx_over() -> void:
	emit_signal("zapturnover")
func _on_spells_shocklevri_over() -> void:
	emit_signal("zapturnover")
func _on_spells_static_over() -> void:
	emit_signal("zapturnover")
	zapshield = true
	zapalreadyusedshield = true
func _on_spells_revivezap_over() -> void:
	emit_signal("zapturnover")
	roll_for_vortex_health()

func roll_for_vortex_health():
	var random_float = randf()
	
	if random_float < 0.33:
		if vortexhealth == 100:
			pass
		else:
			vortexhealth += 10
			print(vortexhealth)
	elif random_float < 0.66:
		if vortexhealth == 100:
			pass
		elif vortexhealth == 90:
			vortexhealth += 10
			print(vortexhealth)
		else:
			vortexhealth += 20
			print(vortexhealth)
	else:
		if vortexhealth == 100:
			pass
		if vortexhealth == 90:
			vortexhealth += 10
			print(vortexhealth)
		elif vortexhealth == 80:
			vortexhealth += 20
			print(vortexhealth)
		elif vortexhealth == 70:
			vortexhealth += 30
			print(vortexhealth)

# Vortex's moves
signal breathlesslyx
signal breathlesslevri
signal incorporeal
signal vortexrevive

func _on_turns_vortex_turn() -> void:
	roll_for_moves_vortex()

func roll_for_moves_vortex():
	var random_float = randf()
	
	if random_float < 0.25:
		if lyxdead:
			print("breathlesslyx")
			emit_signal("breathlesslyx")
		else:
			print("undecided")
			roll_for_moves_vortex()
	elif random_float < 0.50:
		print("breathlesslevri")
		emit_signal("breathlesslevri")
	elif random_float < 0.75:
		if zapdead:
			print("undecided")
			roll_for_moves_vortex()
		elif vortexalreadyusedshield:
			vortexalreadyusedshield = false
			roll_for_moves_vortex()
		else:
			print("incorporeal")
			emit_signal("incorporeal")
	else:
		if zapdead:
			print("undecided")
			roll_for_moves_vortex()
		elif zaphealth < 90:
			print("vortexrevive")
			emit_signal("vortexrevive")
		else:
			print("undecided")
			roll_for_moves_vortex()

var vortexalreadyusedshield := false
func _on_spells_breathlesslyx_over() -> void:
	emit_signal("vortexturnover")
func _on_spells_breathlesslevri_over() -> void:
	emit_signal("vortexturnover")
func _on_spells_incorporeal_over() -> void:
	vortexalreadyusedshield = true
	$VortexIdle.set_modulate("ffffffc8")
	$Timer.start()
func _on_timer_timeout():
	$VortexIdle.set_modulate("ffffff61")
	vortexshield = true
	emit_signal("vortexturnover")
func _on_spells_revivevortex_over() -> void:
	emit_signal("vortexturnover")
	for i in range(1):
		roll_for_zap_health()

func roll_for_zap_health():
	var random_float = randf()
	
	if random_float < 0.33:
		if zaphealth == 100:
			pass
		else:
			zaphealth += 10
			print(zaphealth)
	elif random_float < 0.66:
		if zaphealth == 100:
			pass
		elif zaphealth == 90:
			zaphealth += 10
			print(zaphealth)
		else:
			zaphealth += 20
			print(zaphealth)
	else:
		if zaphealth == 100:
			pass
		if zaphealth == 90:
			zaphealth += 10
			print(zaphealth)
		elif zaphealth == 80:
			zaphealth += 20
			print(zaphealth)
		elif zaphealth == 70:
			zaphealth += 30
			print(zaphealth)

# Damage intake starts here
var zaphealth := 100
var vortexhealth := 100

var zapshield := false
signal zapshielddown

var vortexshield := false
signal vortexshielddown

var doubledamage := false
func _on_levri_infernosdesperationtrait() -> void:
	doubledamage = true
func _on_levri_idtraitstop() -> void:
	doubledamage = false

func _on_spells_strikezap_over() -> void:
	if lyxdead:
		return
	if zapshield:
		zapshield = false
		emit_signal("zapshielddown")
		return
	elif doubledamage:
		zaphealth -= 40
	else:
		zaphealth -= 20
		print(zaphealth)
func _on_spells_strikevortex_over() -> void:
	if lyxdead:
		return
	if vortexshield:
		vortexshield = false
		emit_signal("vortexshielddown")
		return
	elif doubledamage:
		vortexhealth -= 40
	else:
		vortexhealth -= 20
		print(vortexhealth)

func _on_spells_ripzap_over() -> void:
	if lyxdead:
		return
	if zapshield:
		zapshield = false
		emit_signal("zapshielddown")
		return
	elif doubledamage:
		zaphealth -= 20
	else:
		zaphealth -= 10
		print(zaphealth)
func _on_spells_ripvortex_over() -> void:
	if lyxdead:
		return
	if vortexshield:
		vortexshield = false
		emit_signal("vortexshielddown")
		return
	elif doubledamage:
		vortexhealth -= 20
	else:
		vortexhealth -= 10
		print(vortexhealth)

func _on_spells_burnstatusoverzap() -> void:
	if lyxdead:
		return
	elif zapshield:
		zapshield = false
		emit_signal("zapshielddown")
		return
	else:
		zaphealth -= 10
		print(zaphealth)
func _on_spells_burnstatusovervortex() -> void:
	if lyxdead:
		return
	elif vortexshield:
		vortexshield = false
		emit_signal("vortexshielddown")
		emit_signal("vortexturnover")
		return
	else:
		vortexhealth -= 10
		print(vortexhealth)

func _on_spells_rushzap_over() -> void:
	if lyxdead:
		return
	if zapshield:
		zapshield = false
		emit_signal("zapshielddown")
		return
	else:
		rushzap_damage()
func _on_spells_rushvortex_over() -> void:
	if lyxdead:
		return
	if vortexshield:
		vortexshield = false
		emit_signal("vortexshielddown")
		return
	else:
		rushvortex_damage()

func rushzap_damage():
	if lyxdead:
		return
	if zapshield:
		zapshield = false
		emit_signal("zapshielddown")
	else:
		var random_float = randf()
		
		if random_float < 0.25:
			if doubledamage:
				zaphealth -= 20
			else:
				zaphealth -= 10
				print(zaphealth)
		elif random_float < 0.50:
			if doubledamage:
				zaphealth -= 40
			else:
				zaphealth -= 20
				print(zaphealth)
		elif random_float < 0.75:
			if doubledamage:
				zaphealth -= 60
			else:
				zaphealth -= 30
				print(zaphealth)
		else:
			if doubledamage:
				zaphealth -= 80
			else:
				zaphealth -= 40
				print(zaphealth)

func rushvortex_damage():
	if lyxdead:
		return
	if vortexshield:
		vortexshield = false
		emit_signal("vortexshielddown")
	else:
		var random_float = randf()
		
		if random_float < 0.25:
			if doubledamage:
				vortexhealth -= 20
			else:
				vortexhealth -= 10
				print(vortexhealth)
		elif random_float < 0.50:
			if doubledamage:
				vortexhealth -= 40
			else:
				vortexhealth -= 20
				print(vortexhealth)
		elif random_float < 0.75:
			if doubledamage:
				vortexhealth -= 60
			else:
				vortexhealth -= 30
				print(vortexhealth)
		else:
			if doubledamage:
				vortexhealth -= 80
			else:
				vortexhealth -= 40
				print(vortexhealth)

signal zapchosen
signal vortexchosen
var choose := false
func _on_spells_choose() -> void:
	choose = true
	myturn = false

signal ripzapchosen
signal ripvortexchosen
var chooserip := false
func _on_spells_chooserip() -> void:
	chooserip = true
	myturn = false

signal rushzapchosen
signal rushvortexchosen
var chooserush := false
func _on_spells_chooserush() -> void:
	chooserush = true
	myturn = false

func _on_zapshielddown() -> void:
	zapshield = false

func _on_vortexshielddown() -> void:
	vortexshield = false
	$VortexIdle.set_modulate("ffffff")

func _on_turns_vortexshieldoff() -> void:
	vortexshield = false
	$VortexIdle.set_modulate("ffffff")

func _on_turns_zapshieldoff() -> void:
	zapshield = false

var lyxdead := true
var nuked := false
func _on_lyx_lyxdead() -> void:
	if nuked:
		pass
	else:
		lyxdead = false
		nuked = true
		zaphealth -= 40
		print(zaphealth)
		vortexhealth -= 40
		print(vortexhealth)


func _on_arena_2_start() -> void:
	myturn = true


func _on_menu_cease() -> void:
	myturn = false

func _on_menu_uncease() -> void:
	myturn = true
