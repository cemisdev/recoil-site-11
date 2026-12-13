extends Area2D
@onready var player =  PlayerScript.player
func _on_body_entered(body: Node2D) -> void:
	if body == player:
		(player as PlayerScript).gun.cooldown.time = 0
		queue_free()

@onready var defaultScale = scale
var magnitude = Vector2.ONE * 0.2
var elapsed = 0.0
var period = (1/360.0) * 2
func _process(delta: float) -> void:
	scale = defaultScale + magnitude * sin(deg_to_rad(elapsed) / period)
	elapsed += delta
