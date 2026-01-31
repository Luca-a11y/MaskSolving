extends State

@export var masks_scene: PackedScene
@export var spawn_area: Area2D
@onready var game_state: GameState = $"../../GameState"

var mask_number: float = 4

var ares: Dictionary = {"STR" = 15, "DEX" = 5, "COS" = 10, "INT" = 0, "WIS" = 0, "CAR" = 0, "TEXTURE" = "res://ASSETS/Masks/Ares.png"}
var arthemis: Dictionary = {"STR" = 0, "DEX" = 15, "COS" = 0, "INT" = 5, "WIS" = 10, "CAR" = 0, "TEXTURE" = "res://ASSETS/Masks/Artemide.png"}
var apollo: Dictionary = {"STR" = 0, "DEX" = 10, "COS" = 0, "INT" = 0, "WIS" = 5, "CAR" = 15, "TEXTURE" = "res://ASSETS/Masks/Apollo.png"}
var afrodite: Dictionary = {"STR" = 0, "DEX" = 0, "COS" = 0, "INT" = 10, "WIS" = 5, "CAR" = 15, "TEXTURE" = "res://ASSETS/Masks/Afrodite.png"}
var zeus: Dictionary = {"STR" = 15, "DEX" = 0, "COS" = 10, "INT" = 0, "WIS" = 0, "CAR" = 5, "TEXTURE" = "res://ASSETS/Masks/Zeus.png"}
var athena: Dictionary = {"STR" = 10, "DEX" = 0, "COS" = 0, "INT" = 5, "WIS" = 15, "CAR" = 0, "TEXTURE" = "res://ASSETS/Masks/Atena.png"}
var efesto: Dictionary = {"STR" = 5, "DEX" = 0, "COS" = 10, "INT" = 15, "WIS" = 0, "CAR" = 0, "TEXTURE" = "res://ASSETS/Masks/Efesto.png"}
var hermes: Dictionary = {"STR" = 0, "DEX" = 15, "COS" = 0, "INT" = 10, "WIS" = 5, "CAR" = 0 , "TEXTURE" = "res://ASSETS/Masks/Ermes.png"}
var dioniso: Dictionary = {"STR" = 0, "DEX" = 0, "COS" = 15, "INT" = 0, "WIS" = 5, "CAR" = 10, "TEXTURE" = "res://ASSETS/Masks/Dioniso.png"}

var mask_types: Array = [ares, arthemis, apollo, afrodite, zeus, athena, efesto, hermes, dioniso]

func enter():
	var i = 0
	var mask_pool: Array = mask_types
	mask_pool.shuffle()
	
	while i < mask_number:
		var mask = masks_scene.instantiate()
		add_child(mask)
		
		mask.Str = mask_types[i].get("STR")
		mask.Dex = mask_types[i].get("DEX")
		mask.Cos = mask_types[i].get("COS")
		mask.Int = mask_types[i].get("INT")
		mask.Wis = mask_types[i].get("WIS")
		mask.Car = mask_types[i].get("CAR")
		
		var sprite = mask.get_child(0) as Sprite2D
		var texture = load(mask_types[i].get("TEXTURE"))
		
		sprite.texture = texture
		
		mask.position.x = randf_range(spawn_area.position.x - (spawn_area.get_child(0).get_shape().size.x / 2), spawn_area.position.x + (spawn_area.get_child(0).get_shape().size.x / 2))
		mask.position.y = randf_range(spawn_area.position.y - (spawn_area.get_child(0).get_shape().size.y / 2), spawn_area.position.y + (spawn_area.get_child(0).get_shape().size.y / 2))
		game_state.masks.append(mask)
		i += 1
	
	transition.emit("Spawn Enemy")
