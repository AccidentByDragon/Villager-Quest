extends Control

var ui_scene = preload("res://Scenes/UI/unit_ui.tscn")

var player_units = []
var enemy_units = []

func setup_battle():
	while player_units.size() < Data.current_party.size():
		for hero in Data.current_party:
			var new_ui = ui_scene.instantiate()
			new_ui.setup(hero, false)
			player_units.append(hero)
			$HBoxContainer/player_unit_container.add_child(new_ui)
	#while enemy_units < 3:
		#pass
