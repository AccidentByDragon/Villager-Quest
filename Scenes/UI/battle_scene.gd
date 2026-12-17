extends Control

const ui_scene = preload("res://Scenes/UI/unit_ui.tscn")
const TURN_STATE = {
	Enums.BattleState.PLAYER_CHOICE:'Your Turn',
	Enums.BattleState.CPU_CHOICE:'Enemy Turn',
	Enums.BattleState.CALCULATING:'Resolving Actions',
	Enums.BattleState.FINISHED: 'Combat Over'
}
enum Player_Choice {MAIN, ATTACK, DEFEND, SKILL, INVENTORY, ESCAPE}

var round_number := 0
var previous_state: Enums.BattleState
var current_state = Enums.BattleState
var current_menu = Player_Choice
var player_units = []
var enemy_units = []
var battle_units_data = {}
var turn_order = {}
var units_in_battle = []
var has_acted: bool = false

signal battle_over(player_victory: bool)

func setup_battle(enemy_type: Enums.EnemyTypes = Enums.EnemyTypes.Test_enemys):
	while player_units.size() < Data.current_party.size():
		for hero in Data.current_party:
			var new_ui = ui_scene.instantiate()
			new_ui.setup(hero, false)
			player_units.append(hero)
			var battle_pos = 'player_'+str(player_units.size())
			var entry = {'name': hero, 'stats': Data.current_party[hero]['stats']}
			battle_units_data.set(battle_pos, entry)
			$HBoxContainer/player_unit_container.add_child(new_ui)
			units_in_battle.append(str(hero))
	while enemy_units.size() < 3:
		var enemy =Data.ENEMY_TYPES[enemy_type].pick_random()
		var new_enemy = ui_scene.instantiate()
		new_enemy.setup(enemy,true)
		enemy_units.append(enemy)
		var battle_pos = 'enemy_'+str(enemy_units.size())
		var entry = {'name': enemy, 'stats': Data.ENEMY_DATA[enemy]['stats']}
		battle_units_data.set(battle_pos, entry)
		$HBoxContainer/enemy_unit_container.add_child(new_enemy)
		units_in_battle.append(str(enemy))
	current_state = Enums.BattleState.PLAYER_CHOICE
	current_menu = Player_Choice.MAIN
	reset_stats()
	in_battle()

func in_battle():
	#utilise enum to decide current state
	# be able to determine what to do
	#Attempt 1
	#while current_state != Enums.BattleState.FINISHED:
		#match current_state:
			#Enums.BattleState.PLAYER_CHOICE:
				#print(TURN_STATE.get(current_state))
				#previous_state =current_state
				#current_state = Enums.BattleState.CALCULATING
			#Enums.BattleState.CALCULATING:
				#if previous_state == Enums.BattleState.PLAYER_CHOICE:
					#if enemy_units.size() > 0:
						#current_state = Enums.BattleState.CPU_CHOICE
					#else:
						#current_state = Enums.BattleState.FINISHED
						#battle_over.emit(true)
				#else:
					#if player_units.size() > 0:
						#current_state = Enums.BattleState.PLAYER_CHOICE
					#else:
						#current_state = Enums.BattleState.FINISHED
						#battle_over.emit(false)
						# is losing an instant game over?
			#Enums.BattleState.CPU_CHOICE:
				#pass
	# issue how do i connect it to UI?
	# also as is does not account for speed etc
	# could be a good basis for a simultaneous system
	
	# attempt 2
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
					while has_acted == false:
						match current_menu:
							Player_Choice.MAIN:
								$HBoxContainer/battle_menu.grab_focus()
							Player_Choice.ATTACK:
								pass
							Player_Choice.DEFEND:
								pass
							Player_Choice.SKILL:
								pass
							Player_Choice.INVENTORY:
								pass
							Player_Choice.ESCAPE:
								pass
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
				print(turn_order)
				current_state = Enums.BattleState.FINISHED
				#alt variation using array and old version stored in devlog

func reset_stats():
	# we need an int for the round which we can use to track whether to reset a stat or not
	for pos in battle_units_data:
		turn_order.set(pos, battle_units_data[pos]['stats'].get(Enums.Stats.SPEED))
	round_number += 1

func activate_unit(active_unit):
	print(active_unit+ ' is active')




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
