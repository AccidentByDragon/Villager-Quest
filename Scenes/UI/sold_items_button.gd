extends Button

var item: Enums.Resources
var item_cost := 0
var amount := 0


func setup(shop_item: Enums.Resources):
	item = shop_item
	item_cost = Data.RESOURCE_DATA[item]['price']
	$VBoxContainer/item_icon.texture = Data.RESOURCE_DATA[item]['icon']
	$VBoxContainer/item_name.text = Data.RESOURCE_DATA[item]['name']
	$VBoxContainer/item_cost.text = str(item_cost)

func _on_pressed() -> void:
	Data.change_inventory(item, item_cost, amount)
	print('player has brought '+ str(amount) + Data.RESOURCE_DATA[item]['name'])
	print(Data.inventory.values())
