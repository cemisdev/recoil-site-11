extends CharacterBody2D
class_name PlayerScript
#region variables
static var player : CharacterBody2D
@onready var gun : GunScript = $gun
@onready var windSfx : AudioStreamPlayer = $wind
@onready var jumpSfx : AudioStreamPlayer = $jump

const accel = 100.0
const jumpSpeed = -1400.0
const fallMultiplier  = 1.5 #makes player fall faster

const maxWalkSpeed = 1000.0
const maxSpeed = 2000.0
const maxYSpeed = 3000.0

var storedSlopeSpeed := 0.0
# VV added this because typing is on floor is too slow 
# probably would save as much time as not writing this :c
func grounded() -> bool:
	return is_on_floor()
func fastOnSlope() -> bool:
	# VV this makes player fast on slope, just like on source games
	
	var isOnSlope = get_floor_normal().y >= -0.95
	return abs(velocity.x) > maxWalkSpeed and isOnSlope
var jumpBuffer := Buffer.new(self, .16) 
var coyoteTime := Buffer.new(self, .16)
#endregion
func _ready() -> void:
	player = self
func _process(delta: float) -> void:
	jumpBuffer.bufferIf(Input.is_action_just_pressed("jump"))
	fx()
func _physics_process(delta: float) -> void:
	jumpAndFall(delta)
	walk()
	gun.shoot()
	slopeHandle()
	move_and_slide()
func jumpAndFall(delta : float) -> void:
	coyoteTime.bufferIf(grounded())
	if !grounded():
		var appliedGravity = get_gravity()
		#if velocity.y > 0: appliedGravity *= fallMultiplier
		velocity += appliedGravity * delta
		velocity.y = clamp(velocity.y, -maxYSpeed, maxYSpeed)
	if jumpBuffer.active() and (grounded() or coyoteTime.active()) and !fastOnSlope():
		coyoteTime.time = 0
		velocity.y = jumpSpeed
		jumpSfx.pitch_scale = .4 + randf()*.2
		jumpSfx.volume_db = -16 + randf() *4
		jumpSfx.play()
func walk() -> void:
	var direction := Input.get_axis("left", "right")
	var overGroundSpeedLimit = abs(velocity.x + direction * accel) >= maxWalkSpeed
	var accelerating = abs(velocity.x + direction) >= abs(velocity.x)
	
	if !direction:
		if grounded() and !fastOnSlope(): velocity.x = move_toward(velocity.x, 0, accel)
		return
		
	# limit speed achieved only through walking (boring)
	if accelerating and overGroundSpeedLimit:
		if abs(velocity.x) < maxWalkSpeed:
			velocity.x = sign(velocity.x) * maxWalkSpeed
		if grounded() and !fastOnSlope():
			velocity.x = move_toward(velocity.x, sign(velocity.x) * maxWalkSpeed, accel)
	else:
		velocity.x += direction * accel
func slopeHandle() -> void:
	if grounded() and fastOnSlope():
		storedSlopeSpeed = velocity.length() * get_floor_normal().y
	else: 
		velocity.y += storedSlopeSpeed
		storedSlopeSpeed = 0
func fx() -> void:
	var multiplier = sqrt(velocity.length() - maxWalkSpeed* 1.8)/4
	if is_nan(multiplier):
		windSfx.stop()
		return
	
	# camera shake
	cameraFx.shakeOnce(multiplier)
	
	# wind sound
	if !windSfx.playing: windSfx.play()
	var volume = -100.0
	windSfx.volume_db = min(volume + log(multiplier + 1) * 36.0, -10.0)
	windSfx.pitch_scale = multiplier/4

func die() -> void:
	var hitbox = $hitbox
	hitbox.die()
signal playerDeath
