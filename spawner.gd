extends Node2D

@export var Enemy: PackedScene



func _on_timer_timeout() -> void:
	var enemy = Enemy.instantiate()
	enemy.position = position
	get_parent().add_child(enemy)
