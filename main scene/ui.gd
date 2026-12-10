extends CanvasLayer
@onready var shop = $NinePatchRect
@onready var boltStart = $Bolt

func _ready() -> void:
	shop.position = Vector2(1190, 0)
	Signals.shop_move.connect(move)
	boltStart.scale = Vector2(300, 300)
	boltStart.position = Vector2(596, 395)
	var tween = create_tween()
	tween.tween_property(boltStart, "position", Vector2(-222, 829), 0.6)
	var tween2 = create_tween()
	tween2.tween_property(boltStart, "scale", Vector2(7, 7), 0.6)
	
	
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
