extends Button

var item: Enums.Resources
var item_cost := 0
var amount := 1


func setup(shop_item: Enums.Resources):
	item = shop_item
	item_cost = Data.RESOURCE_DATA[item]['price']
	$VBoxContainer/item_icon.texture = Data.RESOURCE_DATA[item]['icon']
	$VBoxContainer/item_name.text = Data.RESOURCE_DATA[item]['name']
	$VBoxContainer/item_cost.text = str(item_cost)


func _on_pressed() -> void:
	if Data.inventory.has(item):
		Data.change_inventory(-item, -item_cost, -amount)
		print('player has sold '+ str(amount) +' '+ Data.RESOURCE_DATA[item]['name'])
		print(Data.inventory.values())
	else:
		print('you cannot sell that')
		#add error box here


func _on_spin_box_value_changed(value: float) -> void:
	amount = int(value)
