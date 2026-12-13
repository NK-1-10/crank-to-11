extends Node2D
var canPressE = false
@onready var hera = $above/hera
@onready var txt_paper = $above/NinePatchRect
@onready var player = $player
@onready var enemy = $enemy
signal next_line

func _ready() -> void:
	player.process_mode = Node.PROCESS_MODE_DISABLED ; enemy.visible = false
	enemy.process_mode = Node.PROCESS_MODE_DISABLED
	$E.visible = false ; hera.position = Vector2(950, 770) 
	txt_paper.position = Vector2(-23, 8.621)
	await get_tree().create_timer(1).timeout
	if Global.play_tutorial: 
		tutorial()

@onready var header = $above/NinePatchRect/who
@onready var text_area = $above/NinePatchRect/txt
func tutorial():
	var tween = create_tween()
	var tween2 = create_tween()
	tween.tween_property(hera, "position", Vector2(950, 470), 0.7)
	tween2.tween_property(txt_paper, "position", Vector2(449, 8.621), 0.7)
	await tween.finished
	Global.Typewriter("Hera -", "You have done it now, Zeus!        (press *space* for next)",header, text_area)
	await next_line
	Global.Typewriter("Hera -", "Hades has let the souls loose to attack you!",header, text_area)
	await next_line
	Global.Typewriter("Hera -", "Use your lightning to send them back.",header, text_area)
	await next_line
	Global.Typewriter("Hera -", "For upgrades, turn to the shop. There you will find new abilities. Good luck!",header, text_area)
	await next_line
	var tween3 = create_tween()
	var tween4 = create_tween()
	tween3.tween_property(hera, "position", Vector2(950, 770) , 0.7)
	tween4.tween_property(txt_paper, "position", Vector2(-23, 8.621), 0.7)
	player.process_mode = Node.PROCESS_MODE_INHERIT ; enemy.visible = true
	enemy.process_mode = Node.PROCESS_MODE_INHERIT

	
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("e") and canPressE:
		print('shop')
		Signals.shop_move.emit("in")
	if Input.is_action_just_pressed("space") and Global.waiting_for_space:
		next_line.emit()


#---- shop 

func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.is_in_group('player'):
		canPressE = false ; $E.visible = false


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group('player'):
		canPressE = true ; $E.visible = true


func _on_pause_pressed() -> void:
	pass # Replace with function body.
