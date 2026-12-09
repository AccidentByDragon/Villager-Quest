extends Control

signal open_shop_tab()
signal open_recruit_tab()

func emit_recruit_tab():
	open_recruit_tab.emit()

func emit_shop_tab():
	open_shop_tab.emit()
