extends CanvasLayer


func mainCooldown(time):
	$cooldown.visible = true
	var newTween = create_tween()
	newTween.tween_property($cooldown/Panel, "scale", Vector2(0, 1), time)
	$cooldown/Panel.scale = Vector2.ONE
	newTween.play()
	await newTween.finished
	$cooldown.visible = false

func powerCooldown(powerID, time):
	var mainContainer = get_child(powerID)
	var insidePanel = mainContainer.get_child(0)
	var newTween = create_tween()
	newTween.tween_property(insidePanel, "scale", Vector2(1, 0), time)
	insidePanel.scale = Vector2.ONE
	insidePanel.visible = true
	newTween.play()
	await newTween.finished
	insidePanel.visible = false
