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
	connect('update_displays', shop_tab.update_inventory)

func _on_pressed() -> void:
	var total_price = item_cost * amount
	if Data.inventory['Gold'] >= total_price:
		Data.change_inventory(item, total_price, amount)
		print('player has brought '+ str(amount) +' '+ Data.RESOURCE_DATA[item]['name'])
		update_displays.emit()
	else:
		print('not enough gold')
		#add error box


func _on_spin_box_value_changed(value: float) -> void:
	amount = int(value)
