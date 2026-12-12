extends CharacterBody2D

var dmg = 1

func _physics_process(delta: float) -> void:
	move_and_slide()

func _ready() -> void:
	while(true):
		$Sprite2D.scale -= Vector2(0.025, 0.025)
		if $Sprite2D.scale.x <= 1: explode()
		await get_tree().create_timer(0.1).timeout

func _on_area_2d_area_entered(area: Area2D) -> void:
	if(!area.is_in_group("enemy") && !area.get_parent().is_in_group("enemy")): return
	if(area.has_method("dmg")):
		area.dmg(dmg)
	elif(area.get_parent().has_method("dmg")):
		area.get_parent().dmg(dmg)
	else:
		print("Enemy area: " + str(area) + " does not contain dmg function")
	
	explode()

func explode():
	queue_free()
