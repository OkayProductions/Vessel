extends Area2D

var inside := false
var myturn := false

signal waityourturn
signal youturn
signal flameclawturnover

signal flameclawdeath

func _ready():
	connect("mouse_entered", Callable(self, "_on_mouse_entered"))
	connect("mouse_exited", Callable(self, "_on_mouse_exited"))
	$FlameClawIdle.play()

func _on_mouse_entered():
	inside = true

func _on_mouse_exited():
	inside = false

func _process(_delta):
	if Input.is_action_just_pressed("Interact") and inside and myturn:
		if $"FlameClawInfo".visible:
			$FlameClawInfo.hide()
			emit_signal("youturn")
		else:
			$FlameClawInfo.show()
			emit_signal("waityourturn")
	else:
		pass
	
	
	if health >= 99:
		$FlameClawHealthBar.play("100")
	if health >= 89 and health <= 99:
		$FlameClawHealthBar.play("90")
	if health >= 79 and health <= 89:
		$FlameClawHealthBar.play("80")
	if health >= 69 and health <= 79:
		$FlameClawHealthBar.play("70")
	if health >= 59 and health <= 69:
		$FlameClawHealthBar.play("60")
	if health >= 49 and health <= 59:
		$FlameClawHealthBar.play("50")
	if health >= 39 and health <= 49:
		$FlameClawHealthBar.play("40")
	if health >= 29 and health <= 39:
		$FlameClawHealthBar.play("30")
	if health >= 19 and health <= 29:
		$FlameClawHealthBar.play("20")
	if health >= 9 and health <= 19:
		$FlameClawHealthBar.play("10")
	if health <= 9:
		$FlameClawHealthBar.play("0")
		emit_signal("flameclawdeath")
		queue_free()

func _on_spells_showidle() -> void:
	$FlameClawIdle.show()
	myturn = true
func _on_spells_hideidle() -> void:
	$FlameClawIdle.hide()
	myturn = false
	$FlameClawInfo.hide()

func _on_levri_waityourturn() -> void: 
	myturn = false
func _on_levri_youturn() -> void:
	myturn = true
func _on_lyx_waityourturn() -> void:
	myturn = false
func _on_lyx_youturn() -> void:
	myturn = true

signal lyxfire
signal levrifire
signal lyxburn
signal levriburn
signal cauterize

func _on_turns_flame_claw_turn() -> void:
	choose_spell()

func choose_spell():
	var random_float = randf()
	
	if random_float < 0.20:
		if lyxdead:
			choose_spell()
		elif lyxshield:
			if random_float < 0.5:
				choose_spell()
			else:
				print("LyxFire")
				emit_signal("lyxfire")
		else:
			print("LyxFire")
			emit_signal("lyxfire")
	elif random_float < 0.40:
		if levrishield:
			if random_float < 0.5:
				choose_spell()
			else:
				print("LevriFire")
				emit_signal("levrifire")
		else:
			print("LevriFire")
			emit_signal("levrifire")
	elif random_float < 0.60:
		if lyxdead:
			choose_spell()
		elif lyxshield:
			if random_float < 0.5:
				choose_spell()
			else:
				print("LyxFire")
				emit_signal("lyxfire")
		else:
			print("LyxBurn")
			emit_signal("lyxburn")
	elif random_float < 0.80:
		if levrishield:
			if random_float < 0.5:
				choose_spell()
			else:
				print("LevriBurn")
				emit_signal("levriburn")
		else:
			print("LevriBurn")
			emit_signal("levriburn")
	elif random_float < 1:
		if health > 90:
			print("healthpass works")
			choose_spell()
		else:
			print("Cauterize")
			emit_signal("cauterize")


func _on_spells_lyxfire_over() -> void:
	emit_signal("flameclawturnover")

func _on_spells_levrifire_over() -> void:
	emit_signal("flameclawturnover")

func _on_spells_lyxburn_over() -> void:
	emit_signal("flameclawturnover")

func _on_spells_levriburn_over() -> void:
	emit_signal("flameclawturnover")

func _on_spells_cauterize_over() -> void:
	emit_signal("flameclawturnover")
	health += 10
	emit_signal("statusbegone")

# Damage intake starts here
signal statusbegone
var health := 100

signal missed
var miss := false

func smoke_trait():
	var random_float = randf()
	
	if random_float < 0.25:
		pass
	elif random_float < 0.50:
		pass
	elif random_float < 0.75:
		pass
	else:
		miss = true

func _on_spells_strike_over() -> void:
	smoke_trait()
	if miss:
		emit_signal("missed")
		miss = false
	else:
		if doubledamage:
			health -= 40
		else:
			health -= 20
			print(health)

signal ripmissed

func _on_spells_rip_over() -> void:
	smoke_trait()
	if miss:
		emit_signal("missed")
		miss = false
		emit_signal("ripmissed")
	else:
		if doubledamage:
			health -= 20
		else:
			health -= 10
			print(health)

func _on_spells_burnstatusover() -> void:
	health -= 10
	print(health)


func _on_spells_rush_over() -> void:
	for i in range(1):
		smoke_trait()
	if miss:
		emit_signal("missed")
		miss = false
	else:
		for i in range(1):
			print("spell hits")
			rush_damage()

func rush_damage():
	var random_float = randf()
	var damagedone := false
	
	if damagedone:
		damagedone = false
		pass
	else:
		if random_float < 0.25:
			if doubledamage:
				health -= 20
				damagedone = true
			else:
				health -= 10
				print(health)
				damagedone = true
		elif random_float < 0.50:
			if doubledamage:
				health -= 40
				damagedone = true
			else:
				health -= 20
				print(health)
				damagedone = true
		elif random_float < 0.75:
			if doubledamage:
				health -= 60
				damagedone = true
			else:
				health -= 30
				print(health)
				damagedone = true
		elif random_float < 1:
			rush_damage()

var doubledamage := false

func _on_levri_infernosdesperationtrait() -> void:
	doubledamage = true

func _on_levri_idtraitstop() -> void:
	doubledamage = false

var lyxdead := false
func _on_lyx_lyxdead() -> void:
	lyxdead = true

var lyxshield := false
func _on_spells_guard_over() -> void:
	lyxshield = true
func _on_turns_guardofflyx() -> void:
	lyxshield = false
	
var levrishield := false
func _on_spells_levri_guard_over() -> void:
	levrishield = true
func _on_turns_guardoff() -> void:
	levrishield = false


func _on_arena_1_start() -> void:
	myturn = true


func _on_menu_cease() -> void:
	myturn = false

func _on_menu_uncease() -> void:
	myturn = true
