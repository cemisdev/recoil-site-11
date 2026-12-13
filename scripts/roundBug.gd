extends CharacterBody2D
class_name roundBug
var accel = 30.0
const maxSpeed = 600
@onready var sprite : AnimatedSprite2D = $sprite
@onready var explosionSfx : AudioStreamPlayer2D = $explosion
@onready var deathParticle : CPUParticles2D = $deathParticle
func _physics_process(delta: float) -> void:
	if !is_on_floor():
		velocity += get_gravity() * delta
	else: velocity.y = 0
	velocity.x += accel
	velocity.x = clamp(velocity.x,-maxSpeed,maxSpeed)
	if is_on_wall():
		velocity.x = 0
		accel *= -1
		position.x += accel/10.0
	if accel > 0:
		sprite.flip_h = false
	else:
		sprite.flip_h = true
		
	move_and_slide()

func die() -> void:
	cameraFx.shake(32.0,.2)
	explosionSfx.reparent(get_parent())
	deathParticle.reparent(get_parent())
	explosionSfx.play()
	deathParticle.emitting = true
	queue_free()
