extends Node2D
var canPressE = false

func _ready() -> void:
	$E.visible = false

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
