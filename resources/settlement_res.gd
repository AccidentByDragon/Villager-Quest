class_name SettlementResource extends Resource

var settlement_cell : Vector2i
@export var settlement_type : Enums.SettlementType
@export var map_texture: Texture2D
@export var icon_texture: Texture2D
@export var settlement_is_shop: bool 
@export var can_be_infested: bool
@export var settlement_sells: Array
@export var settlement_buys: Array

func setup(new_settlement: Enums.SettlementType):
	settlement_type = new_settlement
	icon_texture = Data.SETTLEMENT_DATA[settlement_type]['icon_texture']
	map_texture = Data.SETTLEMENT_DATA[settlement_type]['map_texture']
	settlement_is_shop = Data.SETTLEMENT_DATA[settlement_type]['is_shop']
	can_be_infested = Data.SETTLEMENT_DATA[settlement_type]['can_be_infested']
	settlement_buys = Data.SETTLEMENT_DATA[settlement_type]['buys'].values()
	settlement_sells = Data.SETTLEMENT_DATA[settlement_type]['sells'].values()
