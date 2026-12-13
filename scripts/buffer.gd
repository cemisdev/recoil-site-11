# default timer doesn't suit me, so i made some utilities
extends Node
class_name Buffer
@export var maxTime : float = .24
@export var time : float = 0.0
var abort = false
func _init(parent : Node, _maxTime : float) -> void:
	parent.add_child(self)
	maxTime =  _maxTime
	
func buffer() -> void:
	if !get_tree(): return
	time = maxTime
	abort = true
	await get_tree().process_frame
	abort = false
	elapse()
func elapse() -> void:
	if abort or !get_tree(): return
	time -= get_process_delta_time()
	await get_tree().process_frame
	elapse()
func bufferIf(condition : bool) -> void:
	if condition: buffer()
func active() -> bool:
	return time > 0
func stop() -> void:
	if !get_tree(): return
	time = maxTime
	abort = true
	await get_tree().process_frame
	abort = false
