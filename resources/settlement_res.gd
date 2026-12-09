class_name SettlementResource extends Resource

var settlement_cell : Vector2i
@export var settlement_type : Enums.SettlementType
@export var map_texture: Texture2D
@export var icon_texture: Texture2D
@export var settlement_is_shop: bool 
@export var can_be_infested: bool
@export var settlement_sells: Array[String]
@export var settlement_buys: Array[String]

func setup():
	pass
