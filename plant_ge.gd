extends RigidBody2D

var health = 100;
var need_light = 10;
var need_water = 10;
var need_carbon = 10;
var maturity = 0;
var can_repro = false
var largest_scale = 0.6
var current_scale = 0.1
var lifespan
var mature = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$CollisionShape2D.set_scale(Vector2(current_scale,current_scale))
	$CollisionShape2D/Sprite2D.set_self_modulate(Color(255,255,0,255))


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func reproduce():
	print('go reproduce')
	var new_spawn = (load(scene_file_path) as PackedScene).instantiate()
	new_spawn.position = $".".get_global_position()
	get_tree().get_root().call_deferred('add_child', new_spawn)
	can_repro = false

func _on_meta_timer_timeout() -> void:
	if need_water > 1 and need_light > 1 and need_carbon > 1:
		maturity += 0.1
		if current_scale < largest_scale:
			current_scale += 0.05
			$CollisionShape2D.set_scale(Vector2(current_scale,current_scale))
		if maturity >= 1:
			if mature == false:
				mature = true
				$CollisionShape2D/Sprite2D.set_texture(load("res://assets/Plant_ge_mature.png"))
				$CollisionShape2D/Sprite2D.set_self_modulate(Color(1, 1, 1))
			if $Repro_Timer.is_stopped() and not can_repro:
				$Repro_Timer.start()
		if can_repro:
			reproduce()
	else:
		health -= 8

func _on_repro_timer_timeout() -> void:
	can_repro = true
