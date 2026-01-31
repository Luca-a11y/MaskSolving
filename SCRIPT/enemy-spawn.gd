extends State


@onready var game_state: GameState = $"../../GameState"

@export var enemy_scene: PackedScene
@export var spawn_path: PathFollow2D

var enemy_number: float = 3

var aracne_atena: Dictionary = {"STR" = 0, "DEX" = 6, "COS" = 0, "INT" = 2, "WIS" = 0, "CAR" = 0.5, "TEXTURE" = ""}
var perseo_medusa: Dictionary = {"STR" = 6, "DEX" = 0.5, "COS" = 0, "INT" = 0, "WIS" = 2, "CAR" = 0, "TEXTURE" = ""}
var teseo_minotaur: Dictionary = {"STR" = 2, "DEX" = 6, "COS" = 0, "INT" = 0, "WIS" = 0, "CAR" = 0.5, "TEXTURE" = "res://ASSETS/Events/teseo minutaur.jpg"}
var icaro_dedaro: Dictionary = {"STR" = 6, "DEX" = 0, "COS" = 0, "INT" = 2, "WIS" = 6, "CAR" = 0, "TEXTURE" = "res://ASSETS/Events/Icaro.jpg"}
var orfeo_euridice: Dictionary = {"STR" = 6, "DEX" = 0, "COS" = 0.5, "INT" = 0, "WIS" = 2, "CAR" = 6, "TEXTURE" = ""}
var horsey: Dictionary = {"STR" = 0, "DEX" = 0, "COS" = 2, "INT" = 6, "WIS" = 0.5, "CAR" = 0, "TEXTURE" = ""}
var narciso_eco: Dictionary = {"STR" = 0, "DEX" = 0, "COS" = 2, "INT" = 0, "WIS" = 0.5, "CAR" = 6, "TEXTURE" = "res://ASSETS/Events/Ercole Idra.jpg"}
var ercole_idra: Dictionary = {"STR" = 2, "DEX" = 0, "COS" = 6, "INT" = 0.5, "WIS" = 0, "CAR" = 0, "TEXTURE" = ""}
var ulisse_polifemo: Dictionary = {"STR" = 0, "DEX" = 0.5, "COS" = 0, "INT" = 6, "WIS" = 0, "CAR" = 2, "TEXTURE" = ""}
var achille_ettore: Dictionary = {"STR" = 6, "DEX" = 2, "COS" = 0.5, "INT" = 0, "WIS" = 0, "CAR" = 0, "TEXTURE" = ""}
var ade_persefone: Dictionary = {"STR" = 0.5, "DEX" = 0, "COS" = 6, "INT" = 0, "WIS" = 0, "CAR" = 2, "TEXTURE" = ""}
var pandora: Dictionary = {"STR" = 0, "DEX" = 2, "COS" = 0, "INT" = 0.5, "WIS" = 6, "CAR" = 0, "TEXTURE" = "res://ASSETS/Events/Pandora.jpg"}
var paride: Dictionary = {"STR" = 0, "DEX" = 0.5, "COS" = 0, "INT" = 0, "WIS" = 2, "CAR" = 6, "TEXTURE" = ""}
var apollo_daphne: Dictionary = {"STR" = 0, "DEX" = 6, "COS" = 0, "INT" = 0, "WIS" = 0.5, "CAR" = 2, "TEXTURE" = ""}

var enemy_types: Array = [aracne_atena, perseo_medusa, teseo_minotaur, icaro_dedaro, orfeo_euridice, horsey, narciso_eco, ercole_idra, ulisse_polifemo, achille_ettore, ade_persefone, pandora, paride, apollo_daphne]

func enter():
	var i = 0
	var enemy_pool: Array = enemy_types
	enemy_pool.shuffle()
	
	while i < enemy_number:
		spawn_path.progress_ratio = randf()
		
		var enemy = enemy_scene.instantiate()
		add_child(enemy)
		
		enemy.Str = enemy_types[i].get("STR")
		enemy.Dex = enemy_types[i].get("DEX")
		enemy.Cos = enemy_types[i].get("COS")
		enemy.Int = enemy_types[i].get("INT")
		enemy.Wis = enemy_types[i].get("WIS")
		enemy.Car = enemy_types[i].get("CAR")
		
		enemy.position = spawn_path.position
		game_state.enemies.append(enemy)
		
		i += 1
	
	transition.emit("Move Mask")
