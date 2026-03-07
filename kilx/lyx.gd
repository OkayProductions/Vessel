extends Area2D

var inside := false
var myturn := true

signal waityourturn
signal youturn
signal lyxturnover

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

func _on_levri_waityourturn() -> void: 
	myturn = false
func _on_levri_youturn() -> void:
	myturn = true
func _on_flame_claw_waityourturn() -> void:
	myturn = false
func _on_flame_claw_youturn() -> void:
	myturn = true


func _on_guard_guard() -> void:
	$LyxIdle.hide()
	$LyxIdle.stop()
	$LyxInfo.hide()
	myturn = false
func _on_spells_guard_over() -> void:
	$LyxIdle.show()
	$LyxIdle.play()
	myturn = true
	emit_signal("youturn")
	emit_signal("lyxturnover")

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
