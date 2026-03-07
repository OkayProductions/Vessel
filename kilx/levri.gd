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

func _on_lyx_waityourturn() -> void:
	myturn = false
func _on_lyx_youturn() -> void:
	myturn = true
func _on_flame_claw_waityourturn() -> void:
	myturn = false
func _on_flame_claw_youturn() -> void:
	myturn = true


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
	emit_signal("levriturnover")

func _on_strike_strike() -> void:
	$LevriIdle.hide()
	$LevriIdle.stop()
	$LevriInfo.hide()
	myturn = false
func _on_spells_strike_over() -> void:
	$LevriIdle.show()
	$LevriIdle.play()
	myturn = true
	emit_signal("youturn")
	emit_signal("levriturnover")

func _on_rip_rip() -> void:
	$LevriIdle.hide()
	$LevriIdle.stop()
	$LevriInfo.hide()
	myturn = false
func _on_spells_rip_over() -> void:
	$LevriIdle.show()
	$LevriIdle.play()
	myturn = true
	emit_signal("youturn")
	emit_signal("levriturnover")

func _on_rush_rush() -> void:
	$LevriIdle.hide()
	$LevriIdle.stop()
	$LevriInfo.hide()
	myturn = false
func _on_spells_rush_over() -> void:
	$LevriIdle.show()
	$LevriIdle.play()
	myturn = true
	emit_signal("youturn")
	emit_signal("levriturnover")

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
