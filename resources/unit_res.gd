class_name UnitResource extends Resource

@export var movement_range: int
var is_hero: bool
var stats : Dictionary
var stat_changes: Dictionary
var max_hitpoints: int
var hitpoints: int
var attack: int
var defense: int
var magic: int
var speed: int
var level: int
var exp_points: int
var name: String
var current_skills: Dictionary
var defeated: bool
var action_set: bool

func setup(is_enemy: bool, new_name: String, unit_stats: Dictionary = {}):
	var internal_data
	if is_enemy == true:
		internal_data = Data.ENEMY_DATA[new_name]
	else:
		if unit_stats.size() != 0:
			internal_data = unit_stats
		else:
			internal_data = Data.current_party[new_name]
		exp_points = internal_data['exp']
	stats = internal_data['stats']
	max_hitpoints = internal_data['stats'][Enums.Stats.HITPOINTS]
	hitpoints = internal_data['stats'][Enums.Stats.HITPOINTS]
	attack = internal_data['stats'][Enums.Stats.ATTACK]
	defense = internal_data['stats'][Enums.Stats.DEFENSE]
	magic = internal_data['stats'][Enums.Stats.MAGIC]
	speed = internal_data['stats'][Enums.Stats.SPEED]
	# set level too
	defeated = false
	name = new_name

func calculate_damage(incoming_attack: int):
	var damage = incoming_attack - defense
	hitpoints -= damage
	print(name + ' is being attacked and took ' + str(damage) +' damage')

func update_stats(changed_stat: String, modifier: int, duration: int):
	stat_changes.set(changed_stat, {'modifier': modifier, 'duration': duration})
	match changed_stat:
		'attack':
			attack += modifier
		'defense':
			defense += modifier
		'magic':
			magic += modifier
		'speed':
			speed += modifier

func set_action():
	action_set = true

func update_overworld():
	stats.set(Enums.Stats.HITPOINTS, hitpoints)
	Data.current_party[name]['stats'] = stats

func give_position():
	pass
