extends CanvasLayer
@onready var everything = $credits
var time = 10.0
var time_hera = 11.0
@onready var zeus = $zeus
@onready var hera = $hera
var start_pos ; var  start_pos_hera

@onready var slipper = $HeraSlipper
@onready var bolt = $Bolt

signal stop

func _ready() -> void:
	start_pos = zeus.global_position
	start_pos_hera = hera.global_position
	everything.position=everything.global_position
	spin(bolt) ; spin(slipper)
	var tween = create_tween()
	tween.tween_property(everything, "position:y", -1800, 10)
	await tween.finished
	for t in spin_tweens:
		t.kill()
	var tween2 = create_tween()
	tween2.tween_property(bolt, "scale", Vector2(800, 800), 0.7)
	await tween2.finished
	get_tree().change_scene_to_file("res://main_menu.tscn")
	




# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	time += delta
	zeus.position.x = start_pos.x + sin(time*2)*40
	zeus.position.y = start_pos.y + sin(time*4)*10
	time_hera += delta
	hera.position.x = start_pos_hera.x + sin(time_hera*2)*40
	hera.position.y = start_pos_hera.y + sin(time_hera*4)*10
	
var spin_tweens = []

func spin(what):
	var tween = create_tween().set_loops()
	tween.tween_property(what, "rotation", TAU, 4).as_relative()
	spin_tweens.append(tween)
