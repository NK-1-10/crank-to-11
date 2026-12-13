extends NinePatchRect

var prices = [30, 100, 500, 100]

func _ready() -> void:
	await get_tree().create_timer(1).timeout
	setColors()
	
	for i in get_children():
		for x in i.get_children():
			if x is Button:
				x.connect("pressed", buyUpgrade.bind(int(i.name), x))

func setColors():
	for i in get_child_count():
		var child = get_child(i)
		if child is not Panel: continue
		var levelInd = child.get_child(1)
		var gottenLevel = Global.levels[i-1]
		for x in levelInd.get_child_count():
			if gottenLevel >= 11:
				levelInd.get_child(x).color = Color.AQUAMARINE
			elif x+1 <= gottenLevel:
				levelInd.get_child(x).color = Color.WHITE
			else:
				levelInd.get_child(x).color = Color.BLACK

func buyUpgrade(id, btn):
	if Global.money < prices[id]: return
	Global.money -= prices[id]
	Global.levels[id] += 1
	
	if(Global.levels[id] == 1):
		Signals.unlockedSkill.emit(id)
	elif Global.levels[id] >= 11:
		btn.get_child(0).text = "max level"
		btn.disabled = true
	else:
		prices[id] = int(prices[id] * 1.5)
		btn.get_child(0).text = "upgrade"
		btn.get_child(1).text = str(prices[id]) + "$"
	
	setColors()
	
	for i in Global.levels:
		if i < 11: return
	
	get_parent().get_parent().ending("win")
