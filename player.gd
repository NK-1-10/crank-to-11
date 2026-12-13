extends CharacterBody2D

const speed = 50
const deceleration = 15
const maxSpeed = 750
@export var boltSpeed = 600

@onready var cooldownUI = $cooldownUI

var onCooldown = false
var powers = ["thunder", "ray", "helper"]
var powerCooldowns = [false, false, false]


func _physics_process(delta: float) -> void:
	var dirX := Input.get_axis("A", "D")
	var dirY := Input.get_axis("W", "S")
	var dir = Vector2(dirX, dirY).normalized()
	
	if dir.x != 0:
		velocity.x = clamp(velocity.x + dir.x * speed, -maxSpeed, maxSpeed)
	else:
		velocity.x = move_toward(velocity.x, 0, deceleration)
	
	if dir.y != 0:
		velocity.y = clamp(velocity.y + dir.y * speed, -maxSpeed, maxSpeed)
	else:
		velocity.y = move_toward(velocity.y, 0, deceleration)
	
	if velocity.x < 0:
		$AnimatedSprite2D.flip_h = true
	elif velocity.x > 0:
		$AnimatedSprite2D.flip_h = false
		
	move_and_slide()

@onready var lightningBoltScene = preload("res://lightningBolt.tscn")

func _input(event: InputEvent) -> void:
	if onCooldown: return
	
	if event.is_action_pressed("Click"):
		onCooldown = true
		Sfx.playLazer()
		var stats = UpgradeStats.stats[0][Global.levels[0]]
		for i in stats["amount"]:
			var mousePos = get_global_mouse_position()
			var newBolt: CharacterBody2D = lightningBoltScene.instantiate()
			newBolt.dmg = stats["dmg"]
			newBolt.split = stats["split"]
			newBolt.global_position = global_position
			newBolt.look_at(mousePos)
			newBolt.velocity = newBolt.global_position.direction_to(mousePos).rotated(randf_range(-0.3, 0.3)) * stats["speed"]
			get_parent().add_child(newBolt)
			startCooldown(0.3)
	
	if event.is_action_pressed("Q"):
		usePower(0)
	if event.is_action_pressed("R"):
		usePower(1)

func usePower(powerID):
	if(powerCooldowns[powerID] == true): return
	if(Global.levels[powerID+1] < 1): return
	
	cooldownUI.powerCooldown(powerID, 1)
	
	powerCooldowns[powerID] = true
	call(powers[powerID], powerID)

var thunderScene = preload("res://thunder_strike.tscn")

func thunder(powerID):
	Sfx.playAttackSFX()
	var stats = UpgradeStats.stats[1][Global.levels[1]]
	for i in stats["amount"]:
		var newThunderScene = thunderScene.instantiate()
		var globalMousePos = get_global_mouse_position()
		newThunderScene.global_position = globalMousePos + Vector2(randf_range(-30, 30), randf_range(-30, 30))
		get_parent().add_child(newThunderScene)
		newThunderScene.strike(stats["range"], stats["dmg"], stats["scale"])
	
	await get_tree().create_timer(1).timeout
	
	powerCooldowns[powerID] = false

var rayScene = preload("res://lightning_beam.tscn")

func ray(powerID):
	Sfx.playLazer()
	var stats = UpgradeStats.stats[2][Global.levels[2]]
	for i in stats["amount"]:
		var newRay = rayScene.instantiate()
		newRay.scale = Vector2(stats["scale"], stats["scale"])
		get_parent().add_child(newRay)
		newRay.global_position = global_position
		newRay.shoot(stats["dmg"], randf_range(0, 3.14) * i)
	
	await get_tree().create_timer(1).timeout
	
	powerCooldowns[powerID] = false

func startCooldown(time):
	$actionCooldown.start(time)
	cooldownUI.mainCooldown(time)

func _on_action_cooldown_timeout() -> void:
	onCooldown = false

var enemyScene = preload("res://enemy.tscn")
var enemyRespawnTime = 1
var spawned = 0

func enemiesSpawnAround():
	var newEnemy = enemyScene.instantiate()
	spawned += 1
	Global.enemies += 1
	var x = randi_range(-600, 600)
	var ydir = randi_range(-1, 1)
	while ydir == 0:
		ydir = randi_range(-1, 1)
	var y = sqrt(pow(1000, 2) - pow(x, 2)) * ydir
	newEnemy.global_position = global_position + Vector2(x, y)
	get_parent().add_child(newEnemy)
	enemyRespawnTime = 1 - (spawned/300)
	
	if Global.enemies >= 150:
		get_parent().ending("ghosts")
	else:
		$enemyTImer.start(clamp(enemyRespawnTime, 0.0002, 1))

func _on_enemy_t_imer_timeout() -> void:
	enemiesSpawnAround()
