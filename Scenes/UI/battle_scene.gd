extends Control

const ui_scene = preload("res://Scenes/UI/unit_ui.tscn")
const TURN_STATE = {
	Enums.BattleState.PLAYER_CHOICE:'Your Turn',
	Enums.BattleState.CPU_CHOICE:'Enemy Turn',
	Enums.BattleState.CALCULATING:'Resolving Actions',
	Enums.BattleState.FINISHED: 'Combat Over'
}
enum Player_Choice {MAIN, ATTACK, DEFEND, SKILL, INVENTORY, ESCAPE}

var current_active_unit : Object
var round_number := 0
var previous_state: Enums.BattleState
var current_state = Enums.BattleState
var current_menu = Player_Choice
var player_units = []
var enemy_units = []
var units_in_battle = []
var battle_units_data = {}
var turn_order = {}
var intended_targets= {}
var has_acted: bool = false

signal battle_over(player_victory: bool)

func setup_battle(_level: Node2D, enemy_type: Enums.EnemyTypes = Enums.EnemyTypes.Test_enemys, resource: UnitResource = null):
	while player_units.size() < Data.current_party.size():
		for hero in Data.current_party:
			var res = Data.current_party[hero].get('adventurer_resource') # later on we can have other ways to access this
			var new_ui = ui_scene.instantiate()
			player_units.append(new_ui)
			var battle_pos = 'player_'+str(player_units.size())
			new_ui.setup(hero, battle_pos, false, self, res)
			var entry = {'name': hero, 'ui': new_ui}
			battle_units_data.set(battle_pos, entry)
			$HBoxContainer/player_unit_container.add_child(new_ui)
			units_in_battle.append(str(hero))
	while enemy_units.size() < 1:
		var enemy =Data.ENEMY_TYPES[enemy_type].pick_random()
		var new_enemy = ui_scene.instantiate()
		enemy_units.append(new_enemy)
		var battle_pos = 'enemy_'+str(enemy_units.size())
		new_enemy.setup(enemy, battle_pos,true, self, resource)
		var entry = {'name': enemy, 'ui': new_enemy}
		battle_units_data.set(battle_pos, entry)
		$HBoxContainer/enemy_unit_container.add_child(new_enemy)
		units_in_battle.append(str(enemy))
	current_state = Enums.BattleState.PLAYER_CHOICE
	current_menu = Player_Choice.MAIN
	#if battle_over.is_connected(level.end_battle) == false:
		#connect("battle_over", level.end_battle)
	reset_stats()
	in_battle()

func in_battle():
	while current_state != Enums.BattleState.FINISHED:
		match current_state:
			Enums.BattleState.PLAYER_CHOICE:
				# what to do here
				# we want to go through each player unit and pick and action
				# connect the buttons to enums that show the right menus and options
				# where to store the enums?, all the battle system is in this scene so it could be kept locally
				# a for loop going through each unit with a while loop inside awaiting a choice?
				for hero in player_units:
					has_acted = true # set this to false when testing!
					current_active_unit = hero
					if hero.units_resource.action_set == false:
						match current_menu:
							Player_Choice.MAIN:
								pass
							Player_Choice.ATTACK:
								pass
							Player_Choice.DEFEND:
								pass
							Player_Choice.SKILL:
								pass
							Player_Choice.INVENTORY:
								pass
							Player_Choice.ESCAPE:
								has_acted = true
								battle_over.emit()
				current_state = Enums.BattleState.CPU_CHOICE
			Enums.BattleState.CPU_CHOICE:
				current_state = Enums.BattleState.CALCULATING
			Enums.BattleState.CALCULATING:
				var initiative_count = turn_order.values()
				initiative_count.sort_custom(func(a,b): return a > b)
				for i in initiative_count:
						var active_unit = turn_order.find_key(i)
						turn_order.erase(active_unit)
						activate_unit(active_unit)
				reset_stats()
				intended_targets.clear()
				print(turn_order)
				current_state = Enums.BattleState.FINISHED
				#alt variation using array and old version stored in devlog
	$End_timer.start()

func reset_stats():
	# we need an int for the round which we can use to track whether to reset a stat or not
	for pos in battle_units_data:
		var called_unit = battle_units_data[pos]['ui']
		turn_order.set(pos, called_unit.units_resource.speed)
	round_number += 1

func end_battle():
	$End_timer.stop()
	for hero in Data.current_party:
		Data.current_party[hero]['adventurer_resource'].update_overworld()
	battle_over.emit(true)
	for child in $HBoxContainer/player_unit_container.get_children():
		child.queue_free()
	for child in $HBoxContainer/enemy_unit_container.get_children():
		child.queue_free()
	reset_scene()
	print('finished post battle')

func activate_unit(active_unit):
	var acting_unit = battle_units_data[active_unit]['ui']
	var alive = acting_unit.check_hp()
	if alive == true:
		print(active_unit+ ' is active')
	else:
		print(active_unit+ ' is dead')

func unit_targeted(targeted_element, targeted_unit: String):
	if current_state == Enums.BattleState.PLAYER_CHOICE and current_menu != Player_Choice.MAIN and current_menu != Player_Choice.ESCAPE:
		var action_data = {'target position': targeted_unit, 'target': targeted_element, 'action': current_menu}
		intended_targets.set(current_active_unit, action_data)
		current_active_unit.units_resource.set_action()

func resolve_actions():
	for unit in turn_order:
		var actor =battle_units_data[unit]['ui']
		var target =intended_targets[actor]['target']
		var action_to_resolve = intended_targets[actor]['action']
		match action_to_resolve:
			Player_Choice.ATTACK:
				target.units_resource.calculate_damage(actor.units_resource.attack)
			Player_Choice.DEFEND:
				pass
			Player_Choice.SKILL:
				pass
			Player_Choice.INVENTORY:
				pass

func reset_scene():
	current_active_unit= null
	round_number = 0
	previous_state = Enums.BattleState.FINISHED
	current_state = Enums.BattleState.PLAYER_CHOICE
	current_menu = Player_Choice.MAIN
	player_units = []
	enemy_units = []
	units_in_battle = []
	battle_units_data = {}
	turn_order = {}
	intended_targets= {}
	has_acted = false

func _on_attack_battle_scene_pressed() -> void:
	current_menu = Player_Choice.ATTACK

func _on_defend_battle_scene_pressed() -> void:
	current_menu = Player_Choice.DEFEND

func _on_skill_battle_scene_pressed() -> void:
	current_menu = Player_Choice.SKILL

func _on_inventory_battle_scene_pressed() -> void:
	current_menu = Player_Choice.INVENTORY

func _on_escape_battle_scene_pressed() -> void:
	current_menu = Player_Choice.ESCAPE
