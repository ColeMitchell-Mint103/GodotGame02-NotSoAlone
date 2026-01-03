extends Node2D

#@export var MAIN_NODE = $"."
var SELECT = null
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



func _on_power_core_core_select(core: Variant) -> void:
	SELECT = core
	print("Selected core: " + str(core))


func _on_socket_1_socket_select(socket: Variant) -> void:
	print("Selected socket: " + str(socket))
	if SELECT != null:
		SELECT.reparent(socket, false)
		print("Attempted reparent")
		SELECT = null


func _on_base_background_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.is_pressed():
		SELECT = null
		print("Background - Select Cleared")
	
func _on_reserve_core_container_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.is_pressed():
		print("Selected reserve")
		if SELECT != null:
			SELECT.reparent($"ReserveCore Container",false)
			SELECT = null
			print("Put core away.")
