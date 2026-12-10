extends StaticBody2D

@export var res: SettlementResource
var settlment_type: String
signal player_entered(settlement_type: Enums.SettlementType)
signal player_left()

#func _ready() -> void:
	#$Sprite2D.texture = res.map_texture
	#settlment_type = Data.SETTLEMENT_DATA[res.settlement_type]['name']
	#connect('player_entered', level.open_shop)

func setup(level: Node2D, new_res: SettlementResource):
	res = new_res
	#$Sprite2D.texture = res.map_texture
	settlment_type = Data.SETTLEMENT_DATA[res.settlement_type]['name']
	connect('player_entered', level.open_shop)
	connect('player_left', level.close_shop)
	#parent.add_child(self)


func _on_player_detection_body_entered(body: Node2D) -> void:
	if body == get_tree().get_first_node_in_group('Player'):
		print('player entered a ' + settlment_type)
		player_entered.emit(res.settlement_type, self, res)


func _on_player_detection_body_exited(body: Node2D) -> void:
	if body == get_tree().get_first_node_in_group('Player'):
		print('player has left a '+ settlment_type)
		player_left.emit()
