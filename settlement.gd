extends Node2D

@export var res: SettlementResource

func _ready() -> void:
	$Sprite2D.texture = res.map_texture
