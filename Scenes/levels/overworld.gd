extends Node2D

const SETTLEMENT_TYPES={
	'Village': Enums.SettlementType.VILLAGE,
	'Mine': Enums.SettlementType.MINE,
	'Forest': Enums.SettlementType.FOREST,
	'Hunting Camp': Enums.SettlementType.HUNTINGCAMP,
	'Farm': Enums.SettlementType.FARM,
	'Mill': Enums.SettlementType.MILL
}

var astar_grid: AStarGrid2D
@onready var tile_map: TileMapLayer = $TileLayers/GroundLayer
@onready var camera : Camera2D = $Camera2D
@onready var battle_scene: Control = $CanvasLayer/UI/battle_scene
var unit_selected: bool = false
var current_id_path: Array[Vector2i]
var currenty_selected_unit: Node2D
var current_settlement: Node2D
var current_state: Enums.PlayerState

func _ready() -> void:
	astar_grid = AStarGrid2D.new()
	astar_grid.region = tile_map.get_used_rect()
	astar_grid.cell_size = Data.CELL_SIZE
	astar_grid.diagonal_mode = AStarGrid2D.DIAGONAL_MODE_NEVER
	astar_grid.update()
	while Data.available_adventurers.values().size() < 3:
		Data.generate_adventurer()
	currenty_selected_unit = $Characters/Player_Overworld
	current_state = Enums.PlayerState.SETTLEMENT
	for settlement in get_tree().get_nodes_in_group('Settlements'):
		var settlement_res = SettlementResource.new()
		var settlement_type_exists = SETTLEMENT_TYPES.has(settlement.settlement_type_string)
		settlement_res.setup(
			SETTLEMENT_TYPES[settlement.settlement_type_string] if settlement_type_exists 
			else Enums.SettlementType.VILLAGE)
		settlement.setup(self, settlement_res)
		# this will do for now but we need a solution if we want Random generation
		
		# add Function to mark Settlement on Grid


func _physics_process(_delta: float) -> void:
	if current_state == Enums.PlayerState.ACTIVE or current_state == Enums.PlayerState.RESTING:
		get_input()
		if current_id_path.is_empty():
			return
		
		var target_position = tile_map.map_to_local(current_id_path.front())
		currenty_selected_unit.position = currenty_selected_unit.position.move_toward(target_position, 50)
		#print(target_position)
		#print(currenty_selected_unit.position)
		if currenty_selected_unit.position == target_position:
			current_id_path.pop_front()

func get_input():
	if Input.is_action_just_pressed("selected"):
		unit_selected = true
	if Input.is_action_just_pressed("move") and unit_selected == true:
		#print(event.position)
		#var mouse_pos = event.position
		#var tilemap_pos = tile_map.local_to_map(
			#Vector2i(
				#mouse_pos.x/camera.zoom.x/tile_map.scale.x, 
				#mouse_pos.y/camera.zoom.y/tile_map.scale.y)
			#)
		#print(mouse_pos)
		#print(tilemap_pos)
		var mouse_pos = tile_map.to_local(get_global_mouse_position())
		var tile_pos = tile_map.local_to_map(mouse_pos)
		print(mouse_pos)
		print(tile_pos)
		generate_path(currenty_selected_unit, tile_pos)
		#this works, as far as i can tell, the solution was to get the mouse global position
		#instead of event position or viewport position

func generate_path(selected_unit: Node2D, target_pos: Vector2):
	if selected_unit:
		var id_path = astar_grid.get_id_path(
			tile_map.local_to_map(selected_unit.position),
			target_pos
		).slice(1)
		
		if id_path.is_empty() == false:
			current_id_path = id_path

func open_shop(shop_type: Enums.SettlementType, settlment: Node2D, new_res: SettlementResource):
	current_state = Enums.PlayerState.SETTLEMENT
	current_settlement = settlment
	$CanvasLayer/UI/MenuUI/VBoxContainer/SettlementMenu.show()
	var name_to_display = Data.SETTLEMENT_DATA[shop_type]['name']
	$CanvasLayer/UI/MenuUI/VBoxContainer/SettlementMenu.setup(name_to_display, new_res)

func start_battle():
	current_state = Enums.PlayerState.FIGHTING
	battle_scene.setup_battle(self)
	battle_scene.show()
	#for child in battle_scene.get_children():
		##child.show()

func end_battle(_victory: bool):
	current_state = Enums.PlayerState.RESTING
	#for child in battle_scene.get_children():
		#child.hide()
	battle_scene.hide()
	print(battle_scene.visible)

func _on_settlement_menu_open_recruit_tab() -> void:
	$CanvasLayer/UI/RecruitmentTab.setup()
	$CanvasLayer/UI/RecruitmentTab.show()

func _on_settlement_menu_open_shop_tab() -> void:
	$CanvasLayer/UI/ShoppingTab.setup(current_settlement)
	$CanvasLayer/UI/ShoppingTab.show()

func _on_settlement_menu_close_settlement_tab() -> void:
	$CanvasLayer/UI/MenuUI/VBoxContainer/SettlementMenu.hide()
	current_state = Enums.PlayerState.RESTING

func _on_button_button_down() -> void:
		start_battle()
		print('start battle pressed')
