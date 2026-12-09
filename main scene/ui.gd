extends CanvasLayer
@onready var shop = $NinePatchRect

func _ready() -> void:
	shop.position = Vector2(1190, 0)
	Signals.shop_move.connect(move)
	
var shop_end = Vector2(730, 0)

func move(where):
	var n
	if where == "out":
		n = Vector2(1190, 0)
	else : n = Vector2(730, 0)
	
	var tween = create_tween()
	tween.tween_property(shop, "position", n , 0.8)

func _on_x_pressed() -> void:
	move("out")
