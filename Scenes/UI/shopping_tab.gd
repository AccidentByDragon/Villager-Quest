extends Control

var sell_container: VBoxContainer
var buy_container: VBoxContainer
var player_inv_container: VBoxContainer
const sold_item_scene = preload("res://Scenes/UI/sold_items_button.tscn")
const buy_item_scene = preload("res://Scenes/UI/buy_items_button.tscn")
const item_display = preload("res://Scenes/UI/item_display.tscn")

func setup(settlement: Node2D):
	sell_container = $ShopBG/ShopHBoxContainer/ShopDisplayBG/ShopDisplaySettlement/ScrollSell/SellingContainer
	buy_container = $ShopBG/ShopHBoxContainer/ShopDisplayBG/ShopDisplaySettlement/ScrollBuy/BuyingContainer
	player_inv_container = $ShopBG/ShopHBoxContainer/InventoryDisplayBG/InventoryDisplaySettlement/InventoryContainer
	for item in settlement.res.settlement_sells:
		var new_item = sold_item_scene.instantiate()
		new_item.setup(item, self)
		sell_container.add_child(new_item)
	for item in settlement.res.settlement_buys:
		var new_item = buy_item_scene.instantiate()
		new_item.setup(item, self)
		buy_container.add_child(new_item)
	for item in Data.inventory.keys():
		var new_display = item_display.instantiate()
		new_display.setup(item)
		player_inv_container.add_child(new_display)

func update_inventory():
	for item in player_inv_container.get_children():
		item.queue_free()
	for item in Data.inventory.keys():
		var new_display = item_display.instantiate()
		new_display.setup(item)
		player_inv_container.add_child(new_display)

func _on_exit_button_pressed() -> void:
	hide()
	for button in buy_container.get_children():
		button.queue_free()
	for button in sell_container.get_children():
		button.queue_free()
	for item in player_inv_container.get_children():
		item.queue_free()
