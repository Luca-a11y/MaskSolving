extends State

@onready var game_state: GameState = $"../../GameState"

func enter():
	var last_score = game_state.score
	for enemy in game_state.enemies:
		game_state.score += enemy.str_power
		game_state.score += enemy.dex_power
		game_state.score += enemy.cos_power
		game_state.score += enemy.int_power
		game_state.score += enemy.wis_power
		game_state.score += enemy.car_power
	game_state.score = floor(game_state.score)
	print("Score: ", game_state.score - last_score)
	
	for mask in game_state.masks:
		mask.queue_free()
	game_state.masks.clear()
	
	for enemy in game_state.enemies:
		enemy.queue_free()
	game_state.enemies.clear()
	
	transition.emit("Add Masks")
