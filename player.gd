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
		var mousePos = get_global_mouse_position()
		var newBolt: CharacterBody2D = lightningBoltScene.instantiate()
		newBolt.global_position = global_position
		newBolt.look_at(mousePos)
		newBolt.velocity = newBolt.global_position.direction_to(mousePos) * boltSpeed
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
	var newThunderScene = thunderScene.instantiate()
	var globalMousePos = get_global_mouse_position()
	newThunderScene.global_position = globalMousePos
	get_parent().add_child(newThunderScene)
	newThunderScene.strike(200, 1)
	
	await get_tree().create_timer(1).timeout
	
	powerCooldowns[powerID] = false

var rayScene = preload("res://lightning_beam.tscn")

func ray(powerID):
	var newRay = rayScene.instantiate()
	get_parent().add_child(newRay)
	newRay.global_position = global_position
	newRay.shoot(1)
	
	await get_tree().create_timer(1).timeout
	
	powerCooldowns[powerID] = false

func startCooldown(time):
	$actionCooldown.start(time)
	cooldownUI.mainCooldown(time)

func _on_action_cooldown_timeout() -> void:
	onCooldown = false
