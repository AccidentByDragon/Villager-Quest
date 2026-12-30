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
const ADVENTURER_NAMES = [
	'Bob',
	'Steve',
	'Greg'
]
const ADVENTURER_ICONS = [
	preload("res://icon.svg")
]

const STATS_DATA = {
	Enums.Stats.ATTACK : 'Attack',
	Enums.Stats.DEFENSE : 'Defence',
	Enums.Stats.HITPOINTS: 'Hitpoints',
	Enums.Stats.MAGIC: 'Magic',
	Enums.Stats.SPEED: 'Speed'
}

const ENEMY_TYPES = {
	Enums.EnemyTypes.Test_enemys: [
		'test_enemy'
	]
}

const ENEMY_DATA = {
	'test_enemy': {
		'icon': preload("res://icon.svg"),
		'stats': {
			Enums.Stats.ATTACK: 5,
			Enums.Stats.DEFENSE: 3,
			Enums.Stats.HITPOINTS: 8,
			Enums.Stats.MAGIC: 3,
			Enums.Stats.SPEED: 5
		},
		'current hp': 8,
		'max hp': 8
	}
}
# Variables
var available_adventurers = {
}

var current_party = {
}

var inventory = {
	'Gold': 100
}

# functions
func change_inventory(items: Enums.Resources, cost: int, amount: int):
	if inventory.has(items):
		inventory[items] += amount
	else:
		inventory.get_or_add(items, amount)
	inventory['Gold'] -= cost

func change_party(party: Dictionary, added_adventurer_name, added_adventurer, cost:int):
	party.get_or_add(added_adventurer_name, added_adventurer)
	var adventurer_res = UnitResource.new()
	adventurer_res.setup(false, added_adventurer_name, added_adventurer)
	party[added_adventurer_name]['current hp'] = party[added_adventurer_name]['stats'][Enums.Stats.HITPOINTS]
	party[added_adventurer_name]['max hp'] = party[added_adventurer_name]['stats'][Enums.Stats.HITPOINTS]
	inventory['Gold'] -= cost
	party[added_adventurer_name].set('adventurer_resource', adventurer_res)

func generate_adventurer():
	var new_wage = randi_range(3, 6)
	var new_cost = new_wage * 10
	var stats_total = 30
	var stats_array = []
	stat_generation(stats_total, stats_array)
	#for i in stats_array:
		#new_wage += i
	#new_wage = new_wage/ stats_array.size()
	# the above does work, but it makes adventurers very pricey
	var adventurer = {
		'icon' : ADVENTURER_ICONS.pick_random(),
		'stats' : {
			Enums.Stats.ATTACK : stats_array.pop_front(),
			Enums.Stats.DEFENSE : stats_array.pop_front(),
			Enums.Stats.HITPOINTS : stats_array.pop_front() * 10,
			Enums.Stats.MAGIC : stats_array.pop_front(),
			Enums.Stats.SPEED : stats_array.pop_front()
		},
		'current hp': 0,
		'max hp': 0,
		'exp': 0,
		'cost' : new_cost,
		'wage' : new_wage
	}
	available_adventurers.get_or_add(ADVENTURER_NAMES.pick_random(), adventurer)

func stat_generation(total: int, stat_array: Array):
		while stat_array.size() < 5:
			if total > 4:
				var temp_stat = randi_range(4,6) + randi_range(0,2)
				stat_array.append(temp_stat)
				total -= temp_stat
			else:
				stat_array.append(total)

func coord_to_tile_conversion(coords: Vector2i):
	var coord_con = Vector2i(int(coords.x/TILE_SIZE), int(coords.y/TILE_SIZE))
	coord_con.x += -1 if coords.x < 0 else 0
	coord_con.y += -1 if coords.y < 0 else 0
	return coord_con * TILE_SIZE
