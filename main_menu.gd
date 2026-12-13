extends CanvasLayer
var time = 1.0
var start_pos
var start_hover = false
var boltStart = Vector2(-222, 829)
var can_start = true
@onready var zeus = $zeus
@onready var bolt = $Bolt


func _ready() -> void:
	start_pos = zeus.global_position
	bolt.position = boltStart
	bolt.scale = Vector2(7, 7)


func _process(delta: float) -> void:
	time += delta
	zeus.position.x = start_pos.x + sin(time*0.6)*40
	zeus.position.y = start_pos.y + sin(time*1.2)*10
	

func boltIn(where):
	var n
	if where == "in":
		n = Vector2(126, 585)
	else: n = Vector2(-222, 829)
	var tween = create_tween()
	tween.tween_property(bolt, "position",n, 0.3)

func _on_start_mouse_entered() -> void:
	if !can_start: return
	start_hover = true
	boltIn("in")

func _on_start_mouse_exited() -> void:
	start_hover = false
	boltIn("out")

func _on_start_pressed() -> void:
	if !can_start : return
	var tween = create_tween()
	tween.tween_property(bolt, "position", Vector2(596, 395), 0.5)
	var tween2 = create_tween()
	tween2.tween_property(bolt, "scale", Vector2(300, 300), 0.6)
	await tween2.finished
	get_tree().change_scene_to_file("res://main.tscn")


func _on_check_box_toggled(toggled_on: bool) -> void:
	if toggled_on :
		Global.play_tutorial = false
	else: Global.play_tutorial = true


func _on_quit_pressed() -> void:
	get_tree().quit()
