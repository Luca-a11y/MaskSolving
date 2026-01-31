extends Node2D

@export var solved_amount: float = 200

@export_category("Statistics")
@export var Str : int = 0
@export var Dex : int = 0
@export var Cos : int = 0
@export var Int : int = 0
@export var Wis : int = 0
@export var Car : int = 0

var str_power: float = 0.0
var dex_power: float = 0.0
var cos_power: float = 0.0
var int_power: float = 0.0
var wis_power: float = 0.0
var car_power: float = 0.0

@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var text_edit: TextEdit = $TextEdit

func _process(delta: float) -> void:
	var total_power : float = str_power + dex_power + cos_power + int_power + wis_power + car_power
	sprite_2d.material.set_shader_parameter("amount", total_power / solved_amount)
	
	var amount: float = total_power
	text_edit.text = "%s" % amount
