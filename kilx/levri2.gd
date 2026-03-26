extends Area2D

var inside := false
var myturn := true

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
	if Input.is_action_just_pressed("Interact") and inside and myturn:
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
func _on_ptsd_waityourturn() -> void:
	myturn = false
func _on_ptsd_youturn() -> void:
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
func _on_spells_strikezap_over() -> void:
	$LevriIdle.show()
	$LevriIdle.play()
	myturn = true
	emit_signal("youturn")
	emit_signal("levriturnover")
	
	for i in range(1):
		vampirism_trait()
func _on_spells_strikevortex_over() -> void:
	$LevriIdle.show()
	$LevriIdle.play()
	myturn = true
	emit_signal("youturn")
	emit_signal("levriturnover")
	
	for i in range(1):
		vampirism_trait()

func _on_rip_rip() -> void:
	$LevriInfo.hide()
	myturn = false
func _on_spells_ripzap_over() -> void:
	$LevriIdle.show()
	$LevriIdle.play()
	myturn = true
	emit_signal("youturn")
	emit_signal("levriturnover")
	
	for i in range(1):
		vampirism_trait()
func _on_spells_ripvortex_over() -> void:
	$LevriIdle.show()
	$LevriIdle.play()
	myturn = true
	emit_signal("youturn")
	emit_signal("levriturnover")
	
	for i in range(1):
		vampirism_trait()

func _on_rush_rush() -> void:
	$LevriInfo.hide()
	myturn = false
func _on_spells_rushzap_over() -> void:
	$LevriIdle.show()
	$LevriIdle.play()
	myturn = true
	emit_signal("youturn")
	emit_signal("levriturnover")
	
	for i in range(1):
		vampirism_trait()
func _on_spells_rushvortex_over() -> void:
	$LevriIdle.show()
	$LevriIdle.play()
	myturn = true
	emit_signal("youturn")
	emit_signal("levriturnover")
	
	for i in range(1):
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
	guard = true

# Damage intake starts here
signal gaurddown
signal heavyguarddown

var health := 100
var guard := false
var heavyguard := false

func _on_turns_guardoff() -> void:
	guard = false

# Lyx's help
func _on_spells_heavyguard_over() -> void:
	heavyguard = true

func _on_spells_aid_over() -> void:
	if health >100:
		pass
	elif health >70:
		health = 100
	else:
		health += 30

func _on_spells_giver_over() -> void:
	if health >100:
		pass
	elif health >90:
		health = 100
	else:
		health += 10

# Damage yay
func _on_spells_shocklevri_over() -> void:
	if guard:
		guard = false
		emit_signal("gaurddown")
	elif heavyguard:
		heavyguard = false
		emit_signal("heavyguarddown")
	else:
		health -= 20

func _on_spells_breathlesslevri_over() -> void:
	if guard:
		guard = false
		emit_signal("gaurddown")
	elif heavyguard:
		heavyguard = false
		emit_signal("heavyguarddown")
	else:
		health -= 20
