extends Button
@export var goto : String
func _pressed() -> void:
	if goto:
		if get_tree().paused: gameState.togglePause()
		gameState.changeScene(goto)
	
