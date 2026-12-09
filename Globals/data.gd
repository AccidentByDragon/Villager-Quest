extends Node

const TILE_SIZE = 16
const CELL_SIZE = Vector2(TILE_SIZE, TILE_SIZE)

const SETTLEMENT_DATA = {
	Enums.SettlementType.VILLAGE: {
		'map_texture': 'res://icon.svg',
		'icon_texture': 'res://icon.svg',
		'is_shop': false,
		'spawns_hostiles': false,
		'buys': {
			'bread':Enums.Resources.BREAD,
			'meat': Enums.Resources.MEAT,
			'wood':Enums.Resources.WOOD,
			'ore':Enums.Resources.ORE
		},
		'sells': {
			'metal':Enums.Resources.METAL
		},
	},
	Enums.SettlementType.MINE:{
		'map_texture': 'res://icon.svg',
		'icon_texture': 'res://icon.svg',
		'is_shop': true,
		'spawns_hostiles': false,
		'buys': {
			'bread':Enums.Resources.BREAD,
			'meat': Enums.Resources.MEAT,
			'wood':Enums.Resources.WOOD,
			'metal':Enums.Resources.METAL
		},
		'sells': {
			'ore':Enums.Resources.ORE
		},
	},
	Enums.SettlementType.FOREST: {
		'map_texture': 'res://icon.svg',
		'icon_texture': 'res://icon.svg',
		'is_shop': true,
		'spawns_hostiles': false,
		'buys': {
			'bread':Enums.Resources.BREAD,
			'meat': Enums.Resources.MEAT,
			'metal':Enums.Resources.METAL
		},
		'sells': {
			'wood':Enums.Resources.WOOD
		},
	},
	Enums.SettlementType.HUNTINGCAMP: {
		'map_texture': 'res://icon.svg',
		'icon_texture': 'res://icon.svg',
		'is_shop': true,
		'spawns_hostiles': false,
		'buys': {
			'bread':Enums.Resources.BREAD,
			'wood':Enums.Resources.WOOD,
			'metal':Enums.Resources.METAL
		},
		'sells': {
			'meat':Enums.Resources.MEAT,
		},
	},
	Enums.SettlementType.FARM: {
		'map_texture': 'res://icon.svg',
		'icon_texture': 'res://icon.svg',
		'is_shop': true,
		'spawns_hostiles': false,
		'buys': {
			'bread':Enums.Resources.BREAD,
			'metal':Enums.Resources.METAL,
			'wood':Enums.Resources.WOOD
		},
		'sells': {
			'food':Enums.Resources.GRAIN,
			'meat':Enums.Resources.MEAT
		},
	},
	Enums.SettlementType.MILL: {
		'map_texture': 'res://icon.svg',
		'icon_texture': 'res://icon.svg',
		'is_shop': true,
		'spawns_hostiles': false,
		'buys': {
			'grain':Enums.Resources.GRAIN,
			'metal':Enums.Resources.METAL,
			'wood':Enums.Resources.WOOD
		},
		'sells': {
			'bread':Enums.Resources.BREAD,
		},
	},
	Enums.SettlementType.GRAVEYARD: {
		'map_texture': 'res://icon.svg',
		'icon_texture': 'res://icon.svg',
		'is_shop': false,
		'spawns_hostiles': false,
		'buys': {
			
		},
		'sells': {
			
		},
	}
}
const RESOURCE_DATA={
	Enums.Resources.BREAD:{
		'name': 'Bread',
		'price': 0
	},
	Enums.Resources.MEAT:{
		'name': 'Meat',
		'price': 0
	},
	Enums.Resources.ORE:{
		'name': 'Ore',
		'price': 0
	},
	Enums.Resources.WOOD:{
		'name': 'Wood',
		'price': 0
	},
	Enums.Resources.GRAIN:{
		'name': 'Grain',
		'price': 0
	},
	Enums.Resources.METAL:{
		'name': 'Metal',
		'price': 0
	}
}

var available_adventurers = {
	
}

func coord_to_tile_conversion(coords: Vector2i):
	var coord_con = Vector2i(int(coords.x/TILE_SIZE), int(coords.y/TILE_SIZE))
	coord_con.x += -1 if coords.x < 0 else 0
	coord_con.y += -1 if coords.y < 0 else 0
	return coord_con * TILE_SIZE
