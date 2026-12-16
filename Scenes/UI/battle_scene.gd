extends Control

const ui_scene = preload("res://Scenes/UI/unit_ui.tscn")
const TURN_STATE = {
	Enums.BattleState.PLAYER_CHOICE:'Your Turn',
	Enums.BattleState.CPU_CHOICE:'Enemy Turn',
	Enums.BattleState.CALCULATING:'Resolving Actions',
	Enums.BattleState.FINISHED: 'Combat Over'
}
var previous_state: Enums.BattleState
var current_state = Enums.BattleState
var player_units = []
var enemy_units = []
var data_units_in_battle = []
var units_in_battle = []

signal battle_over(player_victory: bool)

func setup_battle(enemy_type: Enums.EnemyTypes = Enums.EnemyTypes.Test_enemys):
	while player_units.size() < Data.current_party.size():
		for hero in Data.current_party:
			var new_ui = ui_scene.instantiate()
			new_ui.setup(hero, false)
			player_units.append(hero)
			data_units_in_battle.append(Data.current_party[hero])
			$HBoxContainer/player_unit_container.add_child(new_ui)
			units_in_battle.append(str(hero))
	while enemy_units.size() < 3:
		var enemy =Data.ENEMY_TYPES[enemy_type].pick_random()
		var new_enemy = ui_scene.instantiate()
		new_enemy.setup(enemy,true)
		enemy_units.append(enemy)
		data_units_in_battle.append(Data.ENEMY_DATA[enemy])
		$HBoxContainer/enemy_unit_container.add_child(new_enemy)
		units_in_battle.append(str(enemy))
	current_state = Enums.BattleState.PLAYER_CHOICE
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
	var initiative_count = [1,2,3,4,5,6,7,8,9,10]
	var turn_order = []
	print(units_in_battle)
	for entry in initiative_count:
		for unit in player_units:
			if Data.current_party[unit]['stats'].get(Enums.Stats.SPEED) == entry:
				turn_order.append(unit)
		for unit in enemy_units:
			if Data.ENEMY_DATA[unit]['stats'].get(Enums.Stats.SPEED)== entry:
				turn_order.append(unit)
	print(turn_order)



	#for unit in enemy_units:
		#var unit_data =Data.ENEMY_DATA.get(unit)
		#units_in_battle.append(unit_data)
	#for unit in player_units:
		#var unit_data =Data.current_party.get(unit)
		#units_in_battle.append(unit_data)
	#var turn_order = {}
	#for entry in initiative_count:
		#turn_order.set(entry, units_in_battle.filter(func(unit): return unit['stats'].get(Enums.Stats.SPEED)== entry))
	#print(turn_order)
