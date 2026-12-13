extends Node2D
class_name GunScript
@onready var player : CharacterBody2D = $".."

@onready var playerSprite : Node2D = $"../body"
@onready var head : Node2D = $"../body/head"
@onready var sprite : Sprite2D = $sprite

var cooldown : Buffer
@export var cooldownMax : float = .8
@export var recoil := 1000.0
@export var bulletScene : PackedScene

func _ready() -> void:
	cooldown = Buffer.new(self, cooldownMax)
	cooldown.buffer()
	cooldown.time = cooldownMax/2
func _process(delta: float) -> void:
	var direction = get_global_mouse_position()
	var flipValue = sign(direction.x - player.global_position.x)
	if flipValue == 0: flipValue = 1
	look_at(direction)
	head.rotation_degrees =	flipValue * rotation_degrees + min(flipValue,0) * 180.0
	#dhead.rotation_degrees = min(head.rotation_degrees, 60.0)
	
	flipSprites(flipValue)
func shoot() -> void:
	var shootCondition = Input.is_action_pressed("shoot") and !cooldown.active()
	if !shootCondition: return
	
	print("shot")
	var direction := Vector2(cos(rotation), sin(rotation))
	cooldown.buffer()
	player.velocity -= direction * recoil
	createBullet()
	cameraFx.shake(16.0, .2)
func createBullet(offset : float = 196.0) -> void:
	var bullet = bulletScene.instantiate()
	get_tree().current_scene.add_child(bullet)
	bullet.rotate(rotation)
	bullet.global_position = global_position + (offset * Vector2.RIGHT.rotated(rotation))
func flipSprites(flipValue : float) -> void:
	if (flipValue < 0):
		sprite.flip_v = true
		playerSprite.scale.x = -1
		#head.scale.y = -1
	else: 
		sprite.flip_v = false
		playerSprite.scale.x = 1
		#head.scale.y = 1
