extends Area2D

var dmg = 1

func strike(size, dmg, scale):
	self.scale = Vector2(scale, scale)
	var newTween = create_tween()
	newTween.tween_property($Sprite2D, "position", Vector2.ZERO, 0.1)
	newTween.play()
	await get_tree().create_timer(0.1).timeout
	$Sprite2D.visible = false
	dmg = dmg
	var newCollisionShape: CollisionShape2D = CollisionShape2D.new()
	var newShape = CircleShape2D.new()
	newShape.radius = size
	newCollisionShape.shape = newShape
	add_child(newCollisionShape)
	newCollisionShape.position = Vector2.ZERO
	$CPUParticles2D.emitting = true
	await get_tree().create_timer(0.1).timeout
	newCollisionShape.queue_free()
	await get_tree().create_timer(1).timeout
	queue_free()

func _on_area_entered(area: Area2D) -> void:
	if(!area.is_in_group("enemy") && !area.get_parent().is_in_group("enemy")): return
	if(area.has_method("dmg")):
		area.dmg(dmg)
	elif(area.get_parent().has_method("dmg")):
		area.get_parent().dmg(dmg)
	else:
		print("Enemy area: " + str(area) + " does not contain dmg function")
