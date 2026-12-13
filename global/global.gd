extends Node

var money = 0
var play_tutorial = true

var enemies = 0

var levels = [1, 0, 0, 0]

func restart():
	money = 0
	levels = [1, 0, 0, 0]

var waiting_for_space = false

var breakT = 0.3
var basicT =0.1
var whoLast = ""
func Typewriter(who, txt, whereWho, whereTxt):
	waiting_for_space = false
	var name = ""
	var text = ""
	if who != whoLast:
		whoLast = who
		for i in range(who.length()):
			name = name+who[i]
			whereWho.text = name
			var time
			if who[i] == "." or who[i]=="!" or who[i]=="?" or who[i]=="-": time = breakT
			elif who[i] == " ": time = 0
			else: time = basicT
			await get_tree().create_timer(time).timeout
	for a in range(txt.length()):
		text = text+txt[a]
		whereTxt.text = text
		var time
		if txt[a] == "." or txt[a]=="!" or txt[a]=="?" or txt[a]=="-": time = breakT
		elif txt[a] == " ": time = 0
		else: time = basicT
		await get_tree().create_timer(time).timeout
	waiting_for_space = true
