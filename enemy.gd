extends CharacterBody2D

@export var speed: int = 100
@export var health: int = 5
@onready var player = get_tree().get_first_node_in_group("player")
@onready var ghost = $baddies

func _ready() -> void:
	var roll = randi_range(0,3)
	ghost.frame = roll

func _physics_process(_delta: float) -> void:
	var direction := global_position.direction_to(player.global_position)
	velocity = direction * speed
	move_and_slide()
	if velocity.x != 0:
		ghost.flip_h = velocity.x < 0

func dmg(dmg: int) -> void:
	health = health - dmg
	if health <= 0:
		die()

func die() -> void:
	queue_free()

func _on_tree_exited() -> void:
	Global.enemies -= 1
	Global.money += randi_range(5, 20)
	Sfx.playCash()
