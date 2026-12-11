extends Control

const adventurer_tab_scene = preload("res://Scenes/UI/adventurer_button.tscn")

func setup():
	for adventurer in Data.available_adventurers:
		var new_adventurer_button = adventurer_tab_scene.instantiate()
		new_adventurer_button.setup(adventurer, self)
		$ColorRect/RecruitmentContainer/ScrollContainer/RecruitableTab.add_child(new_adventurer_button)


func _on_exit_button_pressed() -> void:
	hide()
	for button in $ColorRect/RecruitmentContainer/ScrollContainer/RecruitableTab.get_children():
		if button.is_in_group('CreatedUI'):
			button.queue_free()

func update():
	for button in $ColorRect/RecruitmentContainer/ScrollContainer/RecruitableTab.get_children():
		if button.is_in_group('CreatedUI'):
			button.queue_free()
	for adventurer in Data.available_adventurers:
		var new_adventurer_button = adventurer_tab_scene.instantiate()
		new_adventurer_button.setup(adventurer, self)
		$ColorRect/RecruitmentContainer/ScrollContainer/RecruitableTab.add_child(new_adventurer_button)
