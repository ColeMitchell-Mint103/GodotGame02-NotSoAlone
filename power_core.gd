extends TextureRect

signal core_select(core)
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Control/Core1_Sprite.set_animation("BasicCore1")
	var rootNode = get_node("/root/AloneGame")
	print(rootNode)
	self.core_select.connect(Callable(rootNode, "_on_power_core_core_select"))
	#self.core_select.connect(Callable($"../../..", "_on_power_core_core_select"))


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.is_pressed():
		print("Clicked core")
		core_select.emit(self)
