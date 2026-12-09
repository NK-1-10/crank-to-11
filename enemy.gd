extends CharacterBody2D

@export var speed: int = 50
@export var player: CollisionShape2D

func _physics_process(_delta: float) -> void:
	if not player:
		return

	var direction := global_position.direction_to(player.global_position)
	velocity = direction * speed
	move_and_slide()
