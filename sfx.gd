extends Node2D


func playCash():
	var newSFX: AudioStreamPlayer2D = $Cash.duplicate()
	add_child(newSFX)
	newSFX.play()
	await newSFX.finished
	newSFX.queue_free()

func playAttackSFX():
	var newSFX: AudioStreamPlayer2D = $LightningStrike.duplicate()
	add_child(newSFX)
	newSFX.play()
	await newSFX.finished
	newSFX.queue_free()

func playLazer():
	var newSFX: AudioStreamPlayer2D = $ZapLaser.duplicate()
	add_child(newSFX)
	newSFX.play()
	await newSFX.finished
	newSFX.queue_free()
