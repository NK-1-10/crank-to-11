extends Area2D

var dmg = 1

func strike(size, dmg):
	$Area2D/CollisionShape2D.disabled = false

func _on_area_entered(area: Area2D) -> void:
	if(!area.is_in_group("enemy") && !area.get_parent().is_in_group("enemy")): return
	if(area.has_method("dmg")):
		area.dmg(dmg)
	elif(area.get_parent().has_method("dmg")):
		area.get_parent().dmg(dmg)
	else:
		print("Enemy area: " + str(area) + " does not contain dmg function")
	
	queue_free()
