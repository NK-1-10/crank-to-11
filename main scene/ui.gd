extends CanvasLayer
@onready var shop = $NinePatchRect

func _ready() -> void:
	shop.position = Vector2(1190, 0)
	Signals.shop_move.connect(move)
	
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("pause"):
		pause()

func move(where):
	var n
	if where == "out":
		n = Vector2(1190, 0)
	else : n = Vector2(730, 0)
	
	var tween = create_tween()
	tween.tween_property(shop, "position", n , 0.8)

func _on_x_pressed() -> void:
	move("out")

var is_paused = false
func _on_pause_pressed() -> void:
	pause()
func pause():
	get_tree().paused = !is_paused
	is_paused = !is_paused
