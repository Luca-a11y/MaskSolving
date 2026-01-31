extends State


@onready var camera_2d: Camera2D = $"../../Camera2D"
@onready var game_state: GameState = $"../../GameState"
@onready var area_2d: Area2D = $"../../Area2D"

@export var move_mask_speed: float = 1200.0
@export var time_limit: float = 10.0

var selected_mask: Node2D
var is_mask_selected: bool = false
var curr_time: float = 0.0


func update_parameters():
	var diagonalley : float = Vector2(area_2d.get_child(0).get_shape().size.x, area_2d.get_child(0).get_shape().size.y).length()
	
	for enemy in game_state.enemies:
		enemy.str_power = 0
		enemy.dex_power = 0
		enemy.cos_power = 0
		enemy.int_power = 0
		enemy.wis_power = 0
		enemy.car_power = 0
		
		for mask in game_state.masks:
			var distance = Vector2(abs(mask.position.x - enemy.position.x), abs(mask.position.y - enemy.position.y)).length()
			var normalized_distance = 1 - (distance / diagonalley)
			
			enemy.str_power += mask.Str * normalized_distance * enemy.Str
			enemy.dex_power += mask.Dex * normalized_distance * enemy.Dex
			enemy.cos_power += mask.Cos * normalized_distance * enemy.Cos
			enemy.int_power += mask.Int * normalized_distance * enemy.Int
			enemy.wis_power += mask.Wis * normalized_distance * enemy.Wis
			enemy.car_power += mask.Car * normalized_distance * enemy.Car

func enter():
	update_parameters()


func update(delta: float) -> void:
	var cursor_pos : Vector2 = get_viewport().get_mouse_position()
	cursor_pos += camera_2d.position - (get_viewport().get_visible_rect().size * camera_2d.zoom / 2)
	
	if is_mask_selected:
		if Input.is_action_pressed("click"):
			if !selected_mask:
				is_mask_selected = false
				return 
			
			selected_mask.position = cursor_pos
			
			var mask_shape = selected_mask.get_child(1).get_child(0).get_shape().size
			if selected_mask.position.x + (mask_shape.x / 2) > area_2d.position.x + (area_2d.get_child(0).get_shape().size.x / 2):
				selected_mask.position.x = area_2d.position.x + (area_2d.get_child(0).get_shape().size.x / 2) - (mask_shape.x / 2) 
			if selected_mask.position.x - (mask_shape.x / 2) < area_2d.position.x - (area_2d.get_child(0).get_shape().size.x / 2):
				selected_mask.position.x = area_2d.position.x - (area_2d.get_child(0).get_shape().size.x / 2) + (mask_shape.x / 2) 
			if selected_mask.position.y + (mask_shape.y / 2) > area_2d.position.y + (area_2d.get_child(0).get_shape().size.y / 2):
				selected_mask.position.y = area_2d.position.y + (area_2d.get_child(0).get_shape().size.y / 2) - (mask_shape.y / 2) 
			if selected_mask.position.y - (mask_shape.y / 2) < area_2d.position.y - (area_2d.get_child(0).get_shape().size.y / 2):
				selected_mask.position.y = area_2d.position.y - (area_2d.get_child(0).get_shape().size.y / 2) + (mask_shape.y / 2) 
			
			update_parameters()
			
		if Input.is_action_just_released("click"):
			selected_mask = null
			is_mask_selected = false
	
	if !is_mask_selected and Input.is_action_just_pressed("click"):
		for mask in game_state.masks:
			for child in mask.get_children():
				if child is Area2D:
					if cursor_pos.x < mask.position.x + (child.get_child(0).get_shape().size.x / 2) and cursor_pos.x > mask.position.x - (child.get_child(0).get_shape().size.x / 2) and cursor_pos.y < mask.position.y + (child.get_child(0).get_shape().size.y / 2) and cursor_pos.y > mask.position.y - (child.get_child(0).get_shape().size.y / 2):
						selected_mask = mask
						is_mask_selected = true
	
	curr_time += delta
	if Input.is_action_just_pressed("confirm") or curr_time > time_limit:
		curr_time = 0.0
		transition.emit("End Turn")
