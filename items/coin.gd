extends Area2D
@onready var coin = $AnimatedSprite2D
var values = [1, 2, 3]
var value
var time = 0.0
var start_pos

func _ready() -> void:
	flip()
	coin.frame = 0
	start_pos =global_position
	coin.scale = Vector2(2,2)
	
func _process(delta):
	time += delta
	position.x = start_pos.x + sin(time*2)*25
	position.y = start_pos.y + sin(time*4)*10


func flip():
	var frame = coin.frame
	var roll = randi_range(0, 2);
	var animations = ['base', 'diamond', 'blood'];
	coin.animation = animations[roll];
	value = values[roll]
	coin.frame = frame

func _on_timer_timeout() -> void:
	flip()

func pick_up():
	Global.money = Global.money + value

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group('player'):
		pick_up()
		queue_free()
		

 # -------------------------------------------------------coins appearing
#var coin = preload("res://items/coin.tscn")

#func _on_timer_timeout() -> void:
	#var new_coin = coin.instantiate()
	#new_coin.global_position = global_position
	#get_parent().add_child.call_deferred(new_coin)
	
	
	
