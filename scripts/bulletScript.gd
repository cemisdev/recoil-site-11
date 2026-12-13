extends Area2D
class_name BulletScript
@onready var particles : CPUParticles2D = $particles
@onready var sounds : Array[AudioStreamPlayer2D] = [$shoot, $impact]
@export var speed : int = 40.0

func _ready() -> void:
	for sound in sounds:
		sound.pitch_scale = .8 + randf() * 0.4
		sound.volume_linear = .9 + randf() * 0.3
	sounds[0].play()
func _physics_process(delta: float) -> void:
	var direction = Vector2(cos(rotation), sin(rotation))
	position += direction * speed
func _on_body_entered(body: Node2D) -> void:
	if body == PlayerScript.player: return
	if body as roundBug and body.scale.y < 2:
		(body as roundBug).die()
	die()
func die() -> void:
	sounds[0].reparent(get_parent())
	sounds[1].reparent(get_parent())
	sounds[1].play()
	
	particles.reparent(get_parent())
	particles.emitting = true
	queue_free()
	
