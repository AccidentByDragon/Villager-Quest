extends Control

@export var res: SettlementResource

signal open_shop_tab()
signal open_recruit_tab()
signal close_settlement_tab()

func setup(settlement_name: String, new_res: SettlementResource):
	res = new_res
	$VBoxContainer/ColorRect/VBoxContainer/Label.text = settlement_name

func emit_recruit_tab():
	open_recruit_tab.emit()

func emit_shop_tab():
	open_shop_tab.emit()


func _on_exit_button_pressed() -> void:
	close_settlement_tab.emit()
