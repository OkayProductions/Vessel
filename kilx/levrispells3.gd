extends Node2D

signal royalorder_over
signal strikevenomking_over
signal strikegoopy_over
signal strikegoober_over
signal ripvenomking_over
signal ripgoopy_over
signal ripgoober_over
signal rushvenomking_over
signal rushgoopy_over
signal rushgoober_over

signal idlehide
signal guard_over

var strikevenomking := false
var strikegoopy := false
var strikegoober := false
var ripvenomking := false
var ripgoopy := false
var ripgoober := false
var rushvenomking := false
var rushgoopy := false
var rushgoober := false

func _process(_delta):
	if strikevenomking:
		strikevenomking = false
		emit_signal("idlehide")
		$LevriAttack.show()
		$LevriAttack.play()
		await $LevriAttack.animation_finished
		$"Strike (VenomKing)".show()
		$"Strike (VenomKing)".play("default")
		$LevriSwordSfx.play()
		$"Strike Timer".start()
		
		await $"Strike (VenomKing)".animation_finished
		$LevriAttack.stop()
		$LevriAttack.hide()
		$"Strike (VenomKing)".hide()
		emit_signal("strikevenomking_over")
	
	if strikegoopy:
		strikegoopy = false
		emit_signal("idlehide")
		$LevriAttack.show()
		$LevriAttack.play()
		await $LevriAttack.animation_finished
		$"Strike (Goopy)".show()
		$"Strike (Goopy)".play("default")
		$LevriSwordSfx.play()
		$"Strike Timer".start()
		
		await $"Strike (Goopy)".animation_finished
		$LevriAttack.stop()
		$LevriAttack.hide()
		$"Strike (Goopy)".hide()
		emit_signal("strikegoopy_over")
	
	if strikegoober:
		strikegoober = false
		emit_signal("idlehide")
		$LevriAttack.show()
		$LevriAttack.play()
		await $LevriAttack.animation_finished
		$"Strike (Goober)".show()
		$"Strike (Goober)".play("default")
		$LevriSwordSfx.play()
		$"Strike Timer".start()
		
		await $"Strike (Goober)".animation_finished
		$LevriAttack.stop()
		$LevriAttack.hide()
		$"Strike (Goober)".hide()
		emit_signal("strikegoober_over")
	
	if ripvenomking:
		ripvenomking = false
		emit_signal("idlehide")
		$LevriAttack.show()
		$LevriAttack.play()
		await $LevriAttack.animation_finished
		$"Rip (VenomKing)".show()
		$"Rip (VenomKing)".play("default")
		$LevriSwordSfx3.play()
		
		await $"Rip (VenomKing)".animation_finished
		$LevriAttack.stop()
		$LevriAttack.hide()
		$"Rip (VenomKing)".hide()
		emit_signal("ripvenomking_over")
	
	if ripgoopy:
		ripgoopy = false
		emit_signal("idlehide")
		$LevriAttack.show()
		$LevriAttack.play()
		await $LevriAttack.animation_finished
		$"Rip (Goopy)".show()
		$"Rip (Goopy)".play("default")
		$LevriSwordSfx3.play()
		
		await $"Rip (Goopy)".animation_finished
		$LevriAttack.stop()
		$LevriAttack.hide()
		$"Rip (Goopy)".hide()
		emit_signal("ripgoopy_over")
	
	if ripgoober:
		ripgoober = false
		emit_signal("idlehide")
		$LevriAttack.show()
		$LevriAttack.play()
		await $LevriAttack.animation_finished
		$"Rip (Goober)".show()
		$"Rip (Goober)".play("default")
		$LevriSwordSfx3.play()
		
		await $"Rip (Goober)".animation_finished
		$LevriAttack.stop()
		$LevriAttack.hide()
		$"Rip (Goober)".hide()
		emit_signal("ripgoober_over")
		print("rip spell hit goober")
	
	if rushvenomking:
		rushvenomking = false
		emit_signal("idlehide")
		$LevriAttack.show()
		$LevriAttack.play()
		await $LevriAttack.animation_finished
		$"Rush (VenomKing)".show()
		$"Rush (VenomKing)".play("default")
		$RushSfx.play()
		
		await $"Rush (VenomKing)".animation_finished
		$LevriAttack.stop()
		$LevriAttack.hide()
		$"Rush (VenomKing)".hide()
		emit_signal("rushvenomking_over")
	
	if rushgoopy:
		rushgoopy = false
		emit_signal("idlehide")
		$LevriAttack.show()
		$LevriAttack.play()
		await $LevriAttack.animation_finished
		$"Rush (Goopy)".show()
		$"Rush (Goopy)".play("default")
		$RushSfx.play()
		
		await $"Rush (Goopy)".animation_finished
		$LevriAttack.stop()
		$LevriAttack.hide()
		$"Rush (Goopy)".hide()
		emit_signal("rushgoopy_over")
	
	if rushgoober:
		rushgoober = false
		emit_signal("idlehide")
		$LevriAttack.show()
		$LevriAttack.play()
		await $LevriAttack.animation_finished
		$"Rush (Goober)".show()
		$"Rush (Goober)".play("default")
		$RushSfx.play()
		
		await $"Rush (Goober)".animation_finished
		$LevriAttack.stop()
		$LevriAttack.hide()
		$"Rush (Goober)".hide()
		emit_signal("rushgoober_over")

signal choosestrike
signal chooserip
signal chooserush
signal lyxnotyourturn

func _on_strike_strike() -> void:
	emit_signal("choosestrike")
	emit_signal("lyxnotyourturn")

func _on_rip_rip() -> void:
	emit_signal("chooserip")
	emit_signal("lyxnotyourturn")

func _on_rush_rush() -> void:
	emit_signal("chooserush")
	emit_signal("lyxnotyourturn")

func _on_royal_order_royalorder() -> void:
	$LevriAttack.show()
	$LevriAttack.play()
	await $LevriAttack.animation_finished
	$"Royal Order".show()
	$"Royal Order".play("default")
	$RoyalOrderSfx.play()
	
	await $"Royal Order".animation_finished
	$LevriAttack.stop()
	$LevriAttack.hide()
	$"Royal Order".hide()
	emit_signal("royalorder_over")

func _on_guard_guard() -> void:
	$LevriAttack.show()
	$LevriAttack.play()
	await $LevriAttack.animation_finished
	$Guard.show()
	$Guard.play("default")
	$ShieldSoundSfx.play()
	
	await $Guard.animation_finished
	$LevriAttack.stop()
	$LevriAttack.hide()
	$Guard.play("Guard")
	emit_signal("guard_over")

signal venomkingburnstatusover
signal goopyburnstatusover
signal gooberburnstatusover

func _on_turns_venomkingburnstatus() -> void:
	$"Rip (VenomKing)".show()
	$"Rip (VenomKing)".play("default")
	$LevriSwordSfx3.play()
	await $"Rip (VenomKing)".animation_finished
	$"Rip (VenomKing)".hide()
	emit_signal("venomkingburnstatusover")

func _on_turns_goopyburnstatus() -> void:
	$"Rip (Goopy)".show()
	$"Rip (Goopy)".play("default")
	$LevriSwordSfx3.play()
	await $"Rip (Goopy)".animation_finished
	$"Rip (Goopy)".hide()
	emit_signal("goopyburnstatusover")

func _on_turns_gooberburnstatus() -> void:
	$"Rip (Goober)".show()
	$"Rip (Goober)".play("default")
	$LevriSwordSfx3.play()
	await $"Rip (Goober)".animation_finished
	$"Rip (Goober)".hide()
	emit_signal("gooberburnstatusover")
	print("gooby rip status effect goes off")

func _on_levri_guarddown() -> void:
	$Guard.stop()
	$Guard.hide()

func _on_turns_guardoff() -> void:
	$Guard.stop()
	$Guard.hide()

func _on_venom_king_strikevenomkingchosen() -> void:
	strikevenomking  = true
func _on_venom_king_ripvenomkingchosen() -> void:
	ripvenomking = true
func _on_venom_king_rushvenomkingchosen() -> void:
	rushvenomking = true
func _on_goopy_strikegoopychosen() -> void:
	strikegoopy = true
func _on_goopy_ripgoopychosen() -> void:
	ripgoopy = true
func _on_goopy_rushgoopychosen() -> void:
	rushgoopy = true
func _on_goober_strikegooberchosen() -> void:
	strikegoober = true
func _on_goober_ripgooberchosen() -> void:
	ripgoober = true
func _on_goober_rushgooberchosen() -> void:
	rushgoober = true

func _on_strike_timer_timeout() -> void:
	$LevriSwordSfx2.play()
