extends TextureRect

var represents={}
var is_player: bool
var current_hp: int
var max_hp: int
var current_exp: int
var exp_to_level: int




func setup(character: String, is_enemy: bool):
	if is_enemy == false:
		is_player = true
		represents = Data.current_party.get(character)
		max_hp = represents['stats'].get(Enums.Stats.HITPOINTS)
		current_hp = represents.get('current hp')
		current_exp = represents.get('exp')
		#exp_to_level = Data.EXP_TO_LEVEL[character[current_level]]
		update_values()
	else:
		represents = Data.ENEMY_DATA.get(character)
		max_hp = represents['stats'].get(Enums.Stats.HITPOINTS)
		current_hp = represents.get('current hp')
		update_values()

func update_values():
	$VBoxContainer/Healthbar.max_value = max_hp
	$VBoxContainer/Healthbar.value = current_hp
	if is_player == true:
		$VBoxContainer/ExpBar.value = current_exp
	else:
		$VBoxContainer/ExpBar.hide()
