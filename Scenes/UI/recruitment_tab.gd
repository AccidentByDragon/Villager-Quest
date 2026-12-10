extends Control

var adventurer_tab_scene = preload("res://Scenes/UI/adventurer_button.tscn")

func setup():
	for adventurer in Data.available_adventurers:
		var new_adventurer_button = adventurer_tab_scene.instantiate()
		new_adventurer_button.setup()
		$ColorRect/RecruitmentContainer/RecruitableTab.add_child(new_adventurer_button)


func _on_exit_button_pressed() -> void:
	hide()
	for button in $ColorRect/RecruitmentContainer/RecruitableTab.get_children():
		button.queue_free()
