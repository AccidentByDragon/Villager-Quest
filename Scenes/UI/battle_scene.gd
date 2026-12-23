extends Control

const ui_scene = preload("res://Scenes/UI/unit_ui.tscn")
const target_scene = preload("res://Scenes/UI/targetting_line.tscn")
const TURN_STATE = {
	Enums.BattleState.PLAYER_CHOICE:'Your Turn',
	Enums.BattleState.CPU_CHOICE:'Enemy Turn',
	Enums.BattleState.CALCULATING:'Resolving Actions',
	Enums.BattleState.FINISHED: 'Combat Over'
}
enum Player_Choice {MAIN, ATTACK, DEFEND, SKILL, INVENTORY, ESCAPE}

@onready var attack_button = $HBoxContainer/battle_menu/VBoxContainer/attack_battle_scene
@onready var defend_button = $HBoxContainer/battle_menu/VBoxContainer/defend_battle_scene
@onready var skill_button = $HBoxContainer/battle_menu/VBoxContainer/skill_battle_scene
@onready var inventory_button = $HBoxContainer/battle_menu/VBoxContainer/inventory_battle_scene
var current_active_unit : Object
var round_number := 0
var previous_state: Enums.BattleState
var current_state = Enums.BattleState:
	set(value):
		current_state = value
		battle_state()
var current_menu = Player_Choice
var player_units = []
var enemy_units = []
var units_in_battle = []
var battle_units_data = {}
var turn_order = {}
var intended_targets= {}
var target_lines = {}
var player_choice_enabled: bool = false
var player_victorious: bool

signal battle_over(player_victory: bool)

func setup_battle(level: Node2D, enemy_type: Enums.EnemyTypes = Enums.EnemyTypes.Test_enemys, resource: UnitResource = null):
	while player_units.size() < Data.current_party.size():
		for hero in Data.current_party:
			var res = Data.current_party[hero].get('adventurer_resource') # later on we can have other ways to access this
			var new_ui = ui_scene.instantiate()
			player_units.append(new_ui)
			var battle_pos = 'player_'+str(player_units.size())
			new_ui.setup(hero, battle_pos, false, self, res)
			var entry = {'name': hero, 'ui': new_ui, 'side': 'player'}
			battle_units_data.set(battle_pos, entry)
			$HBoxContainer/player_unit_container.add_child(new_ui)
			units_in_battle.append(str(hero))
	while enemy_units.size() < 3:
		var enemy =Data.ENEMY_TYPES[enemy_type].pick_random()
		var new_enemy = ui_scene.instantiate()
		enemy_units.append(new_enemy)
		var battle_pos = 'enemy_'+str(enemy_units.size())
		new_enemy.setup(enemy, battle_pos,true, self, resource)
		var entry = {'name': enemy, 'ui': new_enemy, 'side': 'enemy'}
		battle_units_data.set(battle_pos, entry)
		$HBoxContainer/enemy_unit_container.add_child(new_enemy)
		units_in_battle.append(str(enemy))
	current_state = Enums.BattleState.PLAYER_CHOICE
	current_menu = Player_Choice.MAIN
	if battle_over.is_connected(level.end_battle) == false:
		connect("battle_over", level.end_battle)
	reset_stats()
	battle_state()

func battle_state():
	#while current_state != Enums.BattleState.FINISHED:
	match current_state:
		Enums.BattleState.PLAYER_CHOICE:
			# what to do here
			# we want to go through each player unit and pick and action
			# connect the buttons to enums that show the right menus and options
			# where to store the enums?, all the battle system is in this scene so it could be kept locally
			if player_choice_enabled == false:
				enable_player_choice()
				player_choice_enabled = true
		Enums.BattleState.CPU_CHOICE:
			print('enemy turn')
			disable_player_choice()
			#Placeholder AI
			for enemy in enemy_units:
				var target = player_units.pick_random()
				var target_position = target.unit_position
				var action_data = {'target position': target_position, 'target': target, 'action': Player_Choice.ATTACK}
				intended_targets.set(enemy, action_data)
			
			current_state = Enums.BattleState.CALCULATING
		Enums.BattleState.CALCULATING:
			print('calculating actions')
			var initiative_count = turn_order.values()
			initiative_count.sort_custom(func(a,b): return a > b)
			for i in initiative_count:
					var active_unit = turn_order.find_key(i)
					turn_order.erase(active_unit)
					activate_unit(active_unit)
			reset_stats()
			intended_targets.clear()
			for targ_line in target_lines:
				var line = target_lines[targ_line]
				line.queue_free()
			print(turn_order)
			check_battle_status()
			#alt variation using array and old version stored in devlog
		Enums.BattleState.FINISHED:
			$End_timer.start()

func check_battle_status():
	if enemy_units.is_empty() == true:
		player_victorious = true
		current_state = Enums.BattleState.FINISHED
	elif player_units.is_empty() == true:
		player_victorious= false
		current_state = Enums.BattleState.FINISHED
	else:
		current_state = Enums.BattleState.PLAYER_CHOICE
		enable_player_choice()
		for button in $HBoxContainer/player_unit_container.get_children():
			button.button_pressed = false
		for button in $HBoxContainer/enemy_unit_container.get_children():
			button.button_pressed = false
		print('top of round')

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

func enable_player_choice():
	for button in $HBoxContainer/enemy_unit_container.get_children():
		if button is BaseButton:
			button.disabled = false

func disable_player_choice():
	for button in $HBoxContainer/enemy_unit_container.get_children():
		if button is BaseButton:
			button.disabled = true

func activate_unit(active_unit):
	var acting_unit = battle_units_data[active_unit]['ui']
	var alive = acting_unit.check_hp()
	if alive == true:
		print(active_unit+ ' is active')
		resolve_actions(acting_unit)
	else:
		print(active_unit+ ' is dead')
		if enemy_units.has(acting_unit):
			enemy_units.erase(acting_unit)
		if intended_targets.has(acting_unit):
			intended_targets.erase(acting_unit)

func unit_targeted(targeted_element, targeted_unit: String, selected: bool):
	if selected == true:
		print(targeted_unit +' has been selected')
		if battle_units_data[targeted_unit]['side']== 'player':
			current_active_unit = targeted_element
			if intended_targets.has(current_active_unit):
				intended_targets.erase(current_active_unit)
				target_lines.erase(current_active_unit)
			if defend_button.button_pressed == true:
				defend_button.button_pressed = false
			if inventory_button.button_pressed == true:
				inventory_button.button_pressed = false
		if battle_units_data[targeted_unit]['side']== 'enemy' and current_active_unit:
			print(str(current_active_unit)+' is targeting '+targeted_unit)
			if current_menu != Player_Choice.MAIN and current_menu != Player_Choice.ESCAPE:
				var action_data = {'target position': targeted_unit, 'target': targeted_element, 'action': current_menu}
				intended_targets.set(current_active_unit, action_data)
				current_active_unit.units_resource.set_action()
				var new_line = target_scene.instantiate()
				new_line.setup(current_active_unit, targeted_element, self)
				target_lines.set(current_active_unit, new_line)
				targeted_element.button_pressed = false
				current_active_unit= null
				if attack_button.button_pressed == true:
					attack_button.button_pressed = false
				if skill_button.button_pressed == true:
					skill_button.button_pressed== false
	else:
		print(targeted_unit +' has been deselected')

func resolve_actions(unit):
	if intended_targets.has(unit):
		var target =intended_targets[unit]['target']
		var action_to_resolve = intended_targets[unit]['action']
		match action_to_resolve:
			Player_Choice.ATTACK:
				target.attacked(unit.units_resource.attack)
				var alive = target.check_hp()
				if alive == false:
					if enemy_units.has(target):
						enemy_units.erase(target)
					if intended_targets.has(target):
						intended_targets.erase(target)
					if target_lines.has(unit):
						var line = target_lines[unit]
						target_lines.erase(unit)
						line.queue_free()
			Player_Choice.DEFEND:
				pass
			Player_Choice.SKILL:
				pass
			Player_Choice.INVENTORY:
				pass
	#current_state = Enums.BattleState.PLAYER_CHOICE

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
	target_lines = {}
	player_choice_enabled = false
	disable_player_choice()

func reset_stats():
	# we need an int for the round which we can use to track whether to reset a stat or not
	for pos in battle_units_data:
		var called_unit = battle_units_data[pos]['ui']
		turn_order.set(pos, called_unit.units_resource.speed)
	round_number += 1

func _on_attack_battle_scene_pressed() -> void:
	if attack_button.button_pressed == true:
		current_menu = Player_Choice.ATTACK

func _on_defend_battle_scene_pressed() -> void:
	if defend_button.button_pressed == true:
		current_menu = Player_Choice.DEFEND

func _on_skill_battle_scene_pressed() -> void:
	if skill_button.button_pressed == true:
		current_menu = Player_Choice.SKILL

func _on_inventory_battle_scene_pressed() -> void:
	if inventory_button.button_pressed == true:
		current_menu = Player_Choice.INVENTORY

func _on_end_turn_button_pressed() -> void:
	if current_state == Enums.BattleState.PLAYER_CHOICE:
		current_state = Enums.BattleState.CPU_CHOICE

func _on_escape_battle_scene_pressed() -> void:
	current_menu = Player_Choice.ESCAPE
