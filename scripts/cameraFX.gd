extends Node
func shake(magnitude = 96.0, time = 0.6) -> void:
	var camera : Camera2D = get_viewport().get_camera_2d()
	var maxTime = time
	if !camera: return
	while time > 0:
		var fallOff = time / maxTime
		var randomShake = Vector2(randf(),randf())
		camera.offset = Vector2.ZERO
		camera.offset = randomShake * magnitude * fallOff
		time -= get_physics_process_delta_time()
		await get_tree().physics_frame
		if !camera: return
	camera.offset = Vector2.ZERO
func shakeOnce(magnitude = 32.0) -> void:
	var camera : Camera2D = get_viewport().get_camera_2d()
	if !camera: return
	var randomShake = Vector2(randf(),randf())
	camera.offset = randomShake * magnitude
	await get_tree().physics_frame
	if !camera: return
	camera.offset = Vector2.ZERO
