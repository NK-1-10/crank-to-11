extends CharacterBody2D


const speed = 60
const deceleration = 30
const maxSpeed = 200
@export var boltSpeed = 200

var onCooldown = false


func _physics_process(delta: float) -> void:
	var dirX := Input.get_axis("A", "D")
	var dirY := Input.get_axis("W", "S")
	var dir = Vector2(dirX, dirY).normalized()
	
	if dir.x != 0:
		velocity.x += clamp(dir.x * speed, -maxSpeed, maxSpeed)
	else:
		velocity.x = move_toward(velocity.x, 0, deceleration)
	
	if dir.y != 0:
		velocity.y += clamp(dir.y * speed, -maxSpeed, maxSpeed)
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

func startCooldown(time):
	$actionCooldown.start(time)

func _on_action_cooldown_timeout() -> void:
	onCooldown = false
