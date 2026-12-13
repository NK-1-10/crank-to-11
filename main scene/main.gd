extends Node2D
var canPressE = false
@onready var hera = $above/hera
@onready var txt_paper = $above/NinePatchRect
@onready var player = $player
@onready var enemy = $enemy
signal next_line
var hSlipper =  preload("res://slipper.tscn")
func _ready() -> void:
	player.process_mode = Node.PROCESS_MODE_DISABLED ; enemy.visible = false
	enemy.process_mode = Node.PROCESS_MODE_DISABLED ; $deathscreen.visible = false
	$E.visible = false ; hera.position = Vector2(950, 770) 
	txt_paper.position = Vector2(-23, 8.621) ; Signals.death.connect(dying)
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


var dead = false
func ending(how):
	var roll
	var endingsGhost = ["All you needed to do was get rid of the ghosts!", "No more powers for you.", "Get down!", "Get out! We'll find someone else to do the job"]
	var endings11 = ["Can't let all that power get to your head.", "No. This cannot be. You musn't get stronger.", "Sit down!", "Seems you've forgotten that we serve for the people, not power"]
	roll = randi_range(0, endingsGhost.size() - 1)
	var t
	if how == "ghosts":
		t = endingsGhost[roll]
	else: t = endings11[roll]
	var tween = create_tween()
	var tween2 = create_tween()
	tween.tween_property(hera, "position", Vector2(950, 470), 0.7)
	tween2.tween_property(txt_paper, "position", Vector2(449, 8.621), 0.7)
	await tween.finished
	await Global.Typewriter("Hera -", t, header, text_area)
	var tween4 = create_tween()
	tween4.tween_property(txt_paper, "position", Vector2(-23, 8.621), 0.7)
	await tween4.finished
	player.process_mode = Node.PROCESS_MODE_INHERIT ; enemy.visible = true
	enemy.process_mode = Node.PROCESS_MODE_INHERIT
	var throw_time = 1.5

	while not dead:
		var new_slipper = hSlipper.instantiate()
		add_child(new_slipper)
		var hera_screen = hera.get_global_transform_with_canvas().origin
		new_slipper.global_position = get_viewport().get_canvas_transform().affine_inverse() * hera_screen
		
		var start = new_slipper.global_position
		var dir = (player.global_position - start).normalized()
		var target = player.global_position + dir * 600   
		var shot = create_tween().set_parallel()
		shot.tween_property(new_slipper, "global_position", target, throw_time)
		shot.tween_property(new_slipper, "rotation", TAU * 3, throw_time).as_relative()
		await shot.finished
		new_slipper.queue_free()
		throw_time = max(throw_time * 0.85, 0.25)
		
func dying():
	if dead:
		return
	dead = true ; $deathscreen.visible = true
	player.process_mode = Node.PROCESS_MODE_DISABLED ; enemy.visible = false
	enemy.process_mode = Node.PROCESS_MODE_DISABLED
	await get_tree().create_timer(5).timeout 
	$deathscreen.visible = false
	await get_tree().create_timer(0.23).timeout 
	get_tree().change_scene_to_file("res://ending.tscn")
