extends CanvasLayer

func _process(delta: float) -> void:
	$coins.text = str(Global.money) + "$"
	print(Global.enemies)
	print(float(Global.enemies*100/150)/100)
	$deathBar/display.scale = Vector2(float(Global.enemies*100/150)/100, 1)

func _ready() -> void:
	Signals.unlockedSkill.connect(unlockSkill)

func unlockSkill(id):
	if(id == 1):
		$power0/disabled.visible = false
	if(id == 2):
		$power1/disabled.visible = false
	if(id == 3):
		$Blahaj.visible = true
		$Blahaj/Timer.start()
	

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

func _on_timer_timeout() -> void:
	Sfx.playCash()
	Global.money += UpgradeStats.stats[3][Global.levels[3]]
