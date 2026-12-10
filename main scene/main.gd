extends Node2D
var canPressE = false
@onready var hera = $above/hera

func _ready() -> void:
	$E.visible = false ; hera.position = Vector2(950, 770)
	if Global.play_tutorial: 
		tutorial()

func tutorial():
	var tween = create_tween()
	tween.tween_property(hera, "position", Vector2(950, 470), 0.5)
	
	
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("e") and canPressE:
		print('shop')
		Signals.shop_move.emit("in")


#---- shop 

func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.is_in_group('player'):
		canPressE = false ; $E.visible = false


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group('player'):
		canPressE = true ; $E.visible = true


func _on_pause_pressed() -> void:
	pass # Replace with function body.
