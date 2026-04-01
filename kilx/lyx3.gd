extends Area2D

var inside := false
var myturn := false

signal waityourturn
signal youturn
signal lyxturnover
signal lyxisdead

func _ready():
	connect("mouse_entered", Callable(self, "_on_mouse_entered"))
	connect("mouse_exited", Callable(self, "_on_mouse_exited"))
	$LyxIdle.play()

func _on_mouse_entered():
	inside = true

func _on_mouse_exited():
	inside = false

func _process(_delta):
	if Input.is_action_just_pressed("Interact") and inside and myturn:
		if $"LyxInfo".visible:
			$LyxInfo.hide()
			emit_signal("youturn")
		else:
			$LyxInfo.show()
			emit_signal("waityourturn")
	else:
		pass
	
	if health >= 99:
		$LyxHealthBar.play("100")
	if health >= 89 and health <= 99:
		$LyxHealthBar.play("90")
	if health >= 79 and health <= 89:
		$LyxHealthBar.play("80")
	if health >= 69 and health <= 79:
		$LyxHealthBar.play("70")
	if health >= 59 and health <= 69:
		$LyxHealthBar.play("60")
	if health >= 49 and health <= 59:
		$LyxHealthBar.play("50")
	if health >= 39 and health <= 49:
		$LyxHealthBar.play("40")
	if health >= 29 and health <= 39:
		$LyxHealthBar.play("30")
	if health >= 19 and health <= 29:
		$LyxHealthBar.play("20")
	if health >= 9 and health <= 19:
		$LyxHealthBar.play("10")
	if health <= 9:
		$LyxHealthBar.play("0")
		emit_signal("lyxisdead")
		self.hide()

func _on_levri_waityourturn() -> void: 
	myturn = false
func _on_levri_youturn() -> void:
	myturn = true
func _on_spells_lyxnotyourturn() -> void:
	myturn = false
func _on_venom_king_waityourturn() -> void:
	myturn = false
func _on_venom_king_youturn() -> void:
	myturn = true
func _on_goopy_waityourturn() -> void:
	myturn = false
func _on_goopy_youturn() -> void:
	myturn = true
func _on_goober_waityourturn() -> void:
	myturn = false
func _on_goober_youturn() -> void:
	myturn = true

func _on_guard_guard() -> void:
	$LyxIdle.hide()
	$LyxIdle.stop()
	$LyxInfo.hide()
	myturn = false
func _on_spells_lyx_guard_over() -> void:
	$LyxIdle.show()
	$LyxIdle.play()
	myturn = true
	emit_signal("youturn")
	emit_signal("lyxturnover")
	guard = true

func _on_heavy_guard_heavyguard() -> void:
	$LyxIdle.hide()
	$LyxIdle.stop()
	$LyxInfo.hide()
	myturn = false
func _on_spells_heavyguard_over() -> void:
	$LyxIdle.show()
	$LyxIdle.play()
	myturn = true
	emit_signal("youturn")
	emit_signal("lyxturnover")

func _on_aid_aid() -> void:
	$LyxIdle.hide()
	$LyxIdle.stop()
	$LyxInfo.hide()
	myturn = false
func _on_spells_aid_over() -> void:
	$LyxIdle.show()
	$LyxIdle.play()
	myturn = true
	emit_signal("youturn")
	emit_signal("lyxturnover")

func _on_giver_giver() -> void:
	$LyxIdle.hide()
	$LyxIdle.stop()
	$LyxInfo.hide()
	myturn = false
func _on_spells_giver_over() -> void:
	$LyxIdle.show()
	$LyxIdle.play()
	myturn = true
	emit_signal("youturn")
	emit_signal("lyxturnover")
	health -= 50

# Damage intake starts here
signal lyxguarddown

var health := 100
var guard := false

func _on_turns_guardofflyx() -> void:
	guard = false

func _on_spells_impulsivelyx_over() -> void:
	if guard:
		guard = false
		emit_signal("lyxguarddown")
	else:
		roll_for_impulsive_damage()

func roll_for_impulsive_damage():
	var random_float = randf()
	
	if random_float < 0.16:
		pass
	elif random_float < 0.32:
		health -= 10
	elif random_float < 0.48:
		health -= 20
	elif random_float < 0.64:
		health -= 30
	elif random_float < 0.80:
		health -= 40
	elif random_float < 0.96:
		health -= 50
	else:
		roll_for_impulsive_damage()

func _on_spells_calculatedlyx_over() -> void:
	if guard:
		guard = false
		emit_signal("lyxguarddown")
	else:
		health -= 20

func _on_spells_handlyx_over() -> void:
	if guard:
		guard = false
		emit_signal("lyxguarddown")
	else:
		health -= 20

func _on_spells_mouthlyx_over() -> void:
	if guard:
		guard = false
		emit_signal("lyxguarddown")
	else:
		health -= 20


func _on_arena_3_start() -> void:
	myturn = true


func _on_menu_cease() -> void:
	myturn = false

func _on_menu_uncease() -> void:
	myturn = true
