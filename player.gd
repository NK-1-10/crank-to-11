extends CharacterBody2D


const SPEED = 400.0


func _physics_process(delta: float) -> void:
	var dirX := Input.get_axis("A", "D")
	var dirY := Input.get_axis("W", "S")
	var dir = Vector2(dirX, dirY).normalized()
	
	if dir:
		velocity = dir * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.y = move_toward(velocity.y, 0, SPEED)

	move_and_slide()
