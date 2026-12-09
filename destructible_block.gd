extends Area2D

@export var health = 10

func dmg(amount):
	health -= amount
	if health <= 0:
		queue_free()
