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

signal battle_over(player_victory: bool)

func setup_battle(enemy_type: Enums.EnemyTypes = Enums.EnemyTypes.Test_enemys):
	while player_units.size() < Data.current_party.size():
		for hero in Data.current_party:
			var new_ui = ui_scene.instantiate()
			new_ui.setup(hero, false)
			player_units.append(hero)
			$HBoxContainer/player_unit_container.add_child(new_ui)
	while enemy_units.size() < 3:
		var enemy =Data.ENEMY_TYPES[enemy_type].pick_random()
		var new_enemy = ui_scene.instantiate()
		new_enemy.setup(enemy,true)
		enemy_units.append(enemy)
		$HBoxContainer/enemy_unit_container.add_child(new_enemy)
	current_state = Enums.BattleState.PLAYER_CHOICE
	in_battle()

func in_battle():
	while current_state != Enums.BattleState.FINISHED:
		match current_state:
			Enums.BattleState.PLAYER_CHOICE:
				print(TURN_STATE.get(current_state))
				previous_state =current_state
				current_state = Enums.BattleState.CALCULATING
			Enums.BattleState.CALCULATING:
				if previous_state == Enums.BattleState.PLAYER_CHOICE:
					if enemy_units.size() > 0:
						current_state = Enums.BattleState.CPU_CHOICE
					else:
						current_state = Enums.BattleState.FINISHED
						battle_over.emit(true)
				else:
					if player_units.size() > 0:
						current_state = Enums.BattleState.PLAYER_CHOICE
					else:
						current_state = Enums.BattleState.FINISHED
						battle_over.emit(false)
						# is losing an instant game over?
			Enums.BattleState.CPU_CHOICE:
				pass
	#utilise enum to decide current state
	# be able to determine what to do
