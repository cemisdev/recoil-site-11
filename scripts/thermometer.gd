extends TextureRect
class_name Thermometer
static var thermometer
@onready var arrow : TextureRect = $arrow
const speed = 360 * 1
var fromAngle = 210.0
var toAngle = -20.0
var currentSignal : Signal
@onready var animationPlayer : AnimationPlayer = $animation
func _ready() -> void:
	thermometer = self
func showThermometer() -> void:
	gameState.leversFlipped += 1
	print("flipped")
	animationPlayer.play("thermometerShow")
	while animationPlayer.is_playing():
		var distance = gameState.leversFlipped / 11.0
		var random = (randf() -0.5) * 10.0
		arrow.rotation_degrees = lerpf(fromAngle,toAngle, distance)
		arrow.rotation_degrees += random
		await get_tree().process_frame
