extends Node
static var deaths : int = 0
var restarting = false
static var leversFlipped : int = 0
func restart(delay : float) -> void:
	if restarting: return
	restarting = true
	await get_tree().create_timer(delay).timeout
	restarting = false
	sceneChanged.emit()
	get_tree().reload_current_scene()

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
signal sceneChanged
func changeScene(path : String) -> void:
	get_tree().change_scene_to_file(path)
	while !get_tree().current_scene: 
		await get_tree().process_frame
	sceneChanged.emit()	

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		togglePause()

func togglePause() -> void:
	if get_tree().current_scene as Control: return
	if get_tree().paused:
		get_tree().paused = false
		var pauseMenu: Control = stopwatch.get_node("control/paused")
		pauseMenu.mouse_filter = Control.MOUSE_FILTER_IGNORE
		pauseMenu.visible = false
	else:

		get_tree().paused = true
		var pauseMenu: Control = stopwatch.get_node("control/paused")
		pauseMenu.mouse_filter = Control.MOUSE_FILTER_STOP
		pauseMenu.visible =true
