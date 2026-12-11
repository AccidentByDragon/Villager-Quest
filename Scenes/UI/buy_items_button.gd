extends Button

var item: Enums.Resources
var item_cost := 0
var amount := 1

signal update_displays()

func setup(shop_item: Enums.Resources, shop_tab: Control):
	item = shop_item
	item_cost = Data.RESOURCE_DATA[item]['price']
	$VBoxContainer/item_icon.texture = Data.RESOURCE_DATA[item]['icon']
	$VBoxContainer/item_name.text = Data.RESOURCE_DATA[item]['name']
	$VBoxContainer/item_cost.text = str(item_cost)
	if Data.inventory.has(item):
		$VBoxContainer/SpinBox.max_value = Data.inventory[item]
	else:
		$VBoxContainer/SpinBox.min_value = 0
		$VBoxContainer/SpinBox.max_value = 0
	connect('update_displays', shop_tab.update_inventory)

func _on_pressed() -> void:
	if Data.inventory.has(item):
		Data.change_inventory(-item, -item_cost, -amount)
		print('player has sold '+ str(amount) +' '+ Data.RESOURCE_DATA[item]['name'])
		update_displays.emit()
	else:
		print('you cannot sell that')
		#add error box here


func _on_spin_box_value_changed(value: float) -> void:
	amount = int(value)
