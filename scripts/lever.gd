extends Area2D
class_name Lever
static var lever : Area2D
@onready var crank : AudioStreamPlayer2D = $crank
@onready var crankFinish : AudioStreamPlayer2D = $"../crankFinish"
@onready var collider : CollisionShape2D = $collider
var hasMouse = false
var lastAngle = -45.0
var leverSpeed = 0.0

func _ready() -> void:
	lever = self
func _on_mouse_entered() -> void:
	hasMouse = true
func _on_mouse_exited() -> void:
	hasMouse = false
func playerNearby() -> bool:
	return collider.global_position.distance_to(PlayerScript.player.global_position) <= 450.0

func _physics_process(delta: float) -> void:
	# VV disables script if fully turned
	if rotation_degrees <= -120:
		rotation_degrees = -135.0
		if LeverBlock.leverBlock:
			LeverBlock.leverBlock.queue_free()
		crankFinish.play()
		Thermometer.thermometer.showThermometer()
		process_mode = Node.PROCESS_MODE_DISABLED
	if hasMouse and Input.is_action_pressed("drag") and playerNearby():
		if !crank.playing:
			crank.play()
		look_at(get_global_mouse_position())
		rotation_degrees = clampf(rotation_degrees,-135,-45)
		
		
		#crank audio effect
		leverSpeed = abs(lastAngle - rotation_degrees)
		lastAngle = rotation_degrees
		crank.pitch_scale = min(sqrt(leverSpeed)*4.0, 6)
		crank.volume_db = min(sqrt(leverSpeed)*4.0, 8)
	elif crank.playing:
		crank.stop()
