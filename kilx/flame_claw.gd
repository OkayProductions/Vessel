extends Area2D

var inside := false
var myturn := true

signal waityourturn
signal youturn
signal flameclawturnover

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
	for i in range(1):
		get_item_rarity()

func get_item_rarity():
	var random_float = randf()
	
	if random_float < 0.20:
		print("LyxFire")
		emit_signal("lyxfire")
	elif random_float < 0.40:
		print("LevriFire")
		emit_signal("levrifire")
	elif random_float < 0.60:
		print("LyxBurn")
		emit_signal("lyxburn")
	elif random_float < 0.80:
		print("LevriBurn")
		emit_signal("levriburn")
	elif random_float < 1:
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
