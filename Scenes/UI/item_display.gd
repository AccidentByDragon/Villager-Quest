extends Panel

var icon: Texture2D
var item_name: String
var amount: int

func setup(item):
	var data = Data.RESOURCE_DATA[item]
	icon = data['icon']
	item_name = data['name']
	amount = Data.inventory[item]
	$VBoxContainer/Item_icon.texture = icon
	$VBoxContainer/Item_name.text = item_name
	$VBoxContainer/Item_amount.text = str(amount)
