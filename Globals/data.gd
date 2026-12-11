extends Node

const TILE_SIZE = 16
const CELL_SIZE = Vector2(TILE_SIZE, TILE_SIZE)

const SETTLEMENT_DATA = {
	Enums.SettlementType.VILLAGE: {
		'name': 'village',
		'map_texture': preload('res://icon.svg'),
		'icon_texture': preload('res://icon.svg'),
		'is_shop': false,
		'can_be_infested': false,
		'buys': {
			'Bread':Enums.Resources.BREAD,
			'Meat': Enums.Resources.MEAT,
			'Wood':Enums.Resources.WOOD,
			'Ore':Enums.Resources.ORE
		},
		'sells': {
			'Metal':Enums.Resources.METAL
		},
	},
	Enums.SettlementType.MINE:{
		'name': 'mine',
		'map_texture': preload('res://icon.svg'),
		'icon_texture': preload('res://icon.svg'),
		'is_shop': true,
		'can_be_infested': true,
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
		'name': 'forest',
		'map_texture': preload('res://icon.svg'),
		'icon_texture': preload('res://icon.svg'),
		'is_shop': true,
		'can_be_infested': true,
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
		'name': 'Hunting Camp',
		'map_texture': preload('res://icon.svg'),
		'icon_texture': preload('res://icon.svg'),
		'is_shop': true,
		'can_be_infested': true,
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
		'name': 'Farm',
		'map_texture': preload('res://icon.svg'),
		'icon_texture': preload('res://icon.svg'),
		'is_shop': true,
		'can_be_infested': true,
		'buys': {
			'Bread':Enums.Resources.BREAD,
			'Metal':Enums.Resources.METAL,
			'Wood':Enums.Resources.WOOD
		},
		'sells': {
			'food':Enums.Resources.GRAIN,
			'meat':Enums.Resources.MEAT
		},
	},
	Enums.SettlementType.MILL: {
		'name': 'Mill',
		'map_texture': preload('res://icon.svg'),
		'icon_texture': preload('res://icon.svg'),
		'is_shop': true,
		'can_be_infested': true,
		'buys': {
			'grain':Enums.Resources.GRAIN,
			'metal':Enums.Resources.METAL,
			'wood':Enums.Resources.WOOD
		},
		'sells': {
			'bread':Enums.Resources.BREAD,
		},
	}
}
const RESOURCE_DATA={
	Enums.Resources.BREAD:{
		'icon': preload("res://icon.svg"),
		'name': 'Bread',
		'price': 5
	},
	Enums.Resources.MEAT:{
		'icon': preload("res://icon.svg"),
		'name': 'Meat',
		'price': 10
	},
	Enums.Resources.ORE:{
		'icon': preload("res://icon.svg"),
		'name': 'Ore',
		'price': 10
	},
	Enums.Resources.WOOD:{
		'icon': preload("res://icon.svg"),
		'name': 'Wood',
		'price': 0
	},
	Enums.Resources.GRAIN:{
		'icon': preload("res://icon.svg"),
		'name': 'Grain',
		'price': 0
	},
	Enums.Resources.METAL:{
		'icon': preload("res://icon.svg"),
		'name': 'Metal',
		'price': 0
	},
	'Gold': {
		'icon': preload("res://icon.svg"),
		'name': 'Gold',
		'price': 0
	}
}

# Variables
var available_adventurers = {
	'adventurer 1': {
		'icon': preload("res://icon.svg"),
		'stats':{
			Enums.Stats.ATTACK: 0,
			Enums.Stats.DEFENSE: 0,
			Enums.Stats.HITPOINTS: 0,
			Enums.Stats.MAGIC: 0,
			Enums.Stats.SPEED: 0,
			}
		},
	'adventurer 2': {
		'icon': preload("res://icon.svg"),
		'stats':{
			Enums.Stats.ATTACK: 0,
			Enums.Stats.DEFENSE: 0,
			Enums.Stats.HITPOINTS: 0,
			Enums.Stats.MAGIC: 0,
			Enums.Stats.SPEED: 0,
			}
		},
}

var current_party = {
}

var inventory = {
	'Gold': 100
}

func change_inventory(items: Enums.Resources, cost: int, amount: int):
	if inventory.has(items):
		inventory[items] += amount
	else:
		inventory.get_or_add(items, amount)
	inventory['Gold'] -= cost

func change_party(party: Dictionary, added_adventurer_name, added_adventurer, cost:int):
	party.get_or_add(added_adventurer_name, added_adventurer)
	inventory['Gold'] -= cost


func coord_to_tile_conversion(coords: Vector2i):
	var coord_con = Vector2i(int(coords.x/TILE_SIZE), int(coords.y/TILE_SIZE))
	coord_con.x += -1 if coords.x < 0 else 0
	coord_con.y += -1 if coords.y < 0 else 0
	return coord_con * TILE_SIZE
