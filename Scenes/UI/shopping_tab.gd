extends Control


var sold_item_scene = preload("res://Scenes/UI/sold_items_button.tscn")

func setup(settlement: Node2D):
	for item in settlement.res.settlement_sells:
		var new_item = sold_item_scene.instantiate()
		new_item.setup(item)
		$ShopBG/ShopHBoxContainer/ShopDisplayBG/ShopDisplaySettlement/SellingContainer.add_child(new_item)
	for item in settlement.res.settlement_buys:
		var new_item = sold_item_scene.instantiate()
		new_item.setup(item)
		$ShopBG/ShopHBoxContainer/ShopDisplayBG/ShopDisplaySettlement/BuyingContainer.add_child(new_item)


func _on_exit_button_pressed() -> void:
	hide()
	for button in $ShopBG/ShopHBoxContainer/ShopDisplayBG/ShopDisplaySettlement/BuyingContainer.get_children():
		button.queue_free()
	for button in $ShopBG/ShopHBoxContainer/ShopDisplayBG/ShopDisplaySettlement/SellingContainer.get_children():
		button.queue_free()
