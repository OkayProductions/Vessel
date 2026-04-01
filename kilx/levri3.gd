extends Area2D

var inside := false
var myturn := false
var notenemyturn := true

signal waityourturn
signal youturn
signal levriturnover

func _ready():
	connect("mouse_entered", Callable(self, "_on_mouse_entered"))
	connect("mouse_exited", Callable(self, "_on_mouse_exited"))
	$LevriIdle.play()

func _on_mouse_entered():
	inside = true

func _on_mouse_exited():
	inside = false

func _process(_delta):
	if Input.is_action_just_pressed("Interact") and inside and myturn and notenemyturn:
		if $"LevriInfo".visible:
			$LevriInfo.hide()
			emit_signal("youturn")
		else:
			$LevriInfo.show()
			emit_signal("waityourturn")
	else:
		pass
	
	if health >= 99:
		$LevriHealthBar.play("100")
		emit_signal("idtraitstop")
	if health >= 89 and health <= 99:
		$LevriHealthBar.play("90")
		emit_signal("idtraitstop")
	if health >= 79 and health <= 89:
		$LevriHealthBar.play("80")
		emit_signal("idtraitstop")
	if health >= 69 and health <= 79:
		$LevriHealthBar.play("70")
		emit_signal("idtraitstop")
	if health >= 59 and health <= 69:
		$LevriHealthBar.play("60")
		emit_signal("idtraitstop")
	if health >= 49 and health <= 59:
		$LevriHealthBar.play("50")
		emit_signal("infernosdesperationtrait")
	if health >= 39 and health <= 49:
		$LevriHealthBar.play("40")
		emit_signal("infernosdesperationtrait")
	if health >= 29 and health <= 39:
		$LevriHealthBar.play("30")
		emit_signal("infernosdesperationtrait")
	if health >= 19 and health <= 29:
		$LevriHealthBar.play("20")
		emit_signal("infernosdesperationtrait")
	if health >= 9 and health <= 19:
		$LevriHealthBar.play("10")
		emit_signal("infernosdesperationtrait")
	if health <= 9:
		$LevriHealthBar.play("0")
		emit_signal("levrideath")
		queue_free()

signal levrideath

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
func _on_goober_waityourturn() -> void:
	myturn = false
func _on_goober_youturn() -> void:
	myturn = true

signal infernosdesperationtrait
signal idtraitstop

func vampirism_trait():
	var random_float = randf()
	
	if random_float < 0.25:
		pass
	elif random_float < 0.50:
		pass
	elif random_float < 0.75:
		pass
	else:
		if health >= 100:
			pass
		else:
			health += 10

func _on_spells_idlehide() -> void:
	$LevriIdle.hide()
	$LevriIdle.stop()


func _on_royal_order_royalorder() -> void:
	$LevriIdle.hide()
	$LevriIdle.stop()
	$LevriInfo.hide()
	myturn = false
func _on_spells_royalorder_over() -> void:
	$LevriIdle.show()
	$LevriIdle.play()
	myturn = true
	emit_signal("youturn")

func _on_strike_strike() -> void:
	$LevriInfo.hide()
	myturn = false
func _on_spells_strikevenomking_over() -> void:
	attack_over()
func _on_spells_strikegoopy_over() -> void:
	attack_over()
func _on_spells_strikegoober_over() -> void:
	attack_over()

func _on_rip_rip() -> void:
	$LevriInfo.hide()
	myturn = false
func _on_spells_ripvenomking_over() -> void:
	attack_over()
func _on_spells_ripgoopy_over() -> void:
	attack_over()
func _on_spells_ripgoober_over() -> void:
	attack_over()

func _on_rush_rush() -> void:
	$LevriInfo.hide()
	myturn = false
func _on_spells_rushvenomking_over() -> void:
	attack_over()
func _on_spells_rushgoopy_over() -> void:
	attack_over()
func _on_spells_rushgoober_over() -> void:
	attack_over()

func attack_over():
	if statuseffect:
		pass
	else:
		$LevriIdle.show()
		$LevriIdle.play()
		myturn = true
		emit_signal("youturn")
		emit_signal("levriturnover")
		notenemyturn = false
		
		vampirism_trait()

func _on_guard_guard() -> void:
	$LevriIdle.hide()
	$LevriIdle.stop()
	$LevriInfo.hide()
	myturn = false
func _on_spells_guard_over() -> void:
	$LevriIdle.show()
	$LevriIdle.play()
	myturn = true
	emit_signal("youturn")
	emit_signal("levriturnover")
	notenemyturn = false
	guard = true

# Lyx's help
func _on_spells_heavyguard_over() -> void:
	heavyguard = true

func _on_turns_heavyguardofflyx() -> void:
	heavyguard = false

func _on_spells_aid_over() -> void:
	if health > 100:
		pass
	elif health > 80:
		health = 100
	else:
		health += 30

func _on_spells_giver_over() -> void:
	if health > 100:
		pass
	elif health > 50:
		health = 100
	else:
		health += 50

# Damage intake starts here
signal guarddown
signal heavyguarddown

var health := 100
var guard := false
var heavyguard := false

func _on_turns_guardoff() -> void:
	guard = false

func _on_spells_impulsivelevri_over() -> void:
	if guard:
		guard = false
		emit_signal("guarddown")
	else:
		roll_for_impulsive_damage()

func roll_for_impulsive_damage():
	var random_float = randf()
	
	if random_float < 0.16:
		pass
	elif random_float < 0.32:
		if heavyguard:
			emit_signal("heavyguarddown")
		else:
			health -= 10
	elif random_float < 0.48:
		if heavyguard:
			emit_signal("heavyguarddown")
		else:
			health -= 20
	elif random_float < 0.64:
		if heavyguard:
			health -= 10
			emit_signal("heavyguarddown")
		else:
			health -= 30
	elif random_float < 0.80:
		if heavyguard:
			health -= 20
			emit_signal("heavyguarddown")
		else:
			health -= 40
	elif random_float < 0.96:
		if heavyguard:
			health -= 30
			emit_signal("heavyguarddown")
		else:
			health -= 50
	else:
		roll_for_impulsive_damage()

func _on_spells_calculatedlevri_over() -> void:
	if guard:
		guard = false
		emit_signal("guarddown")
	elif heavyguard:
		heavyguard = false
		emit_signal("heavyguarddown")
	else:
		health -= 20

func _on_spells_levricalculatedstatus_over() -> void:
	if guard:
		guard = false
		emit_signal("guarddown")
		statuseffect = false
	elif heavyguard:
		heavyguard = false
		emit_signal("heavyguarddown")
		statuseffect = false
	else:
		health -= 20
		statuseffect = false

func _on_spells_handlevri_over() -> void:
	if guard:
		guard = false
		emit_signal("guarddown")
	elif heavyguard:
		heavyguard = false
		emit_signal("heavyguarddown")
	else:
		health -= 20

func _on_spells_mouthlevri_over() -> void:
	if guard:
		guard = false
		emit_signal("guarddown")
	elif heavyguard:
		heavyguard = false
		emit_signal("heavyguarddown")
	else:
		health -= 20

var statuseffect := false
func _on_turns_levricalculatedstatus() -> void:
	statuseffect = true


func _on_arena_3_start() -> void:
	myturn = true


func _on_turns_levri_turn() -> void:
	notenemyturn = true

func _on_turns_lyx_turn() -> void:
	notenemyturn = true


func _on_menu_cease() -> void:
	myturn = false

func _on_menu_uncease() -> void:
	myturn = true
