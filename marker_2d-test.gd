extends Marker2D

var coin = preload("res://items/coin.tscn")

func free() -> void:
	update()

func _on_timer_timeout() -> void:
	var new_coin = coin.instantiate()
	new_coin.global_position = global_position
	get_parent().add_child.call_deferred(new_coin)
	update()
	
	
func update():
	$"../Label".text = str(Global.money)
	
