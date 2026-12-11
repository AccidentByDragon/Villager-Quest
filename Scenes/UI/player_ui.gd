extends HBoxContainer

const adventurer_display = preload("res://Scenes/UI/adventurer_display.tscn")
const item_display = preload("res://Scenes/UI/item_display.tscn")

signal open_main_menu()

func _ready() -> void:
	pass

func update():
	for obj in $Inv_BG/InventoryScreen/VBoxContainer/InventContainer.get_children():
		obj.queue_free()
	for obj in $Party_BG/PartyScreen/VBoxContainer/PartyContainer.get_children():
		obj.queue_free()
	for adventurer in Data.current_party.keys():
		var new_adv_display = adventurer_display.instantiate()
		new_adv_display.setup(adventurer)
		$Party_BG/PartyScreen/VBoxContainer/PartyContainer.add_child(new_adv_display)
	for item in Data.inventory.keys():
		var new_item_display = item_display.instantiate()
		new_item_display.setup(item)
		$Inv_BG/InventoryScreen/VBoxContainer/InventContainer.add_child(new_item_display)

func open_mm():
	open_main_menu.emit()

func _on_inventory_button_pressed() -> void:
	update()
	$Inv_BG/InventoryScreen.show()
	$Inv_BG/Inventory_Button.hide()

func _on_party_button_pressed() -> void:
	update()
	$Party_BG/PartyScreen.show()
	$Party_BG/Party_Button.hide()

func _on_exit_button_inventory_pressed() -> void:
	$Inv_BG/InventoryScreen.hide()
	$Inv_BG/Inventory_Button.show()

func _on_exit_button_party_pressed() -> void:
	$Party_BG/PartyScreen.hide()
	$Party_BG/Party_Button.show()
