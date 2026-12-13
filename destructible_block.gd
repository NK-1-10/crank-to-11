extends Area2D

@export var health = 10
var sprites = ["res://assets/cloud blue coin.PNG", "res://assets/cloud red coin.PNG", "res://assets/could yellow coin.PNG"]
var chosenSprite = null

func _ready() -> void:
	chosenSprite = load(sprites[randi_range(0, sprites.size() - 1)])
	$sprite.texture = chosenSprite

func dmg(amount):
	health -= amount
	if health <= 0: explode()

func explode():
	Global.money += 10
	self.remove_from_group("enemy")
	$CPUParticles2D.texture = chosenSprite
	$sprite.visible = false
	$CPUParticles2D.emitting = true
	await get_tree().create_timer(1).timeout
	queue_free()
