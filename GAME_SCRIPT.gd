extends ColorRect

var slime_list
var playerScore = 10
var health = 500
var coinage = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$GameTimer.start()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



func _on_game_tick() -> void:
	get_tree().call_group('slimes', 'tick', $".")
	$Healthbar.set_value(health)
	$Display_One/Power/Power_Num.set_text(str(health + coinage + playerScore))

func add_health(amount):
	health += amount

func add_coin(amount):
	coinage += amount
