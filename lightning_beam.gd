extends Area2D

var dmg = 1

func shoot(damage, rotated = 0):
	dmg = damage
	
	var mousePos = get_global_mouse_position()
	look_at(mousePos)
	self.rotate(rotated)
	await get_tree().create_timer(0.1).timeout
	queue_free()

func _on_area_entered(area: Area2D) -> void:
	if(!area.is_in_group("enemy") && !area.get_parent().is_in_group("enemy")): return
	if(area.has_method("dmg")):
		area.dmg(dmg)
	elif(area.get_parent().has_method("dmg")):
		area.get_parent().dmg(dmg)
	else:
		print("Enemy area: " + str(area) + " does not contain dmg function")
