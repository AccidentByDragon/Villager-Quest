extends Node2D

var astar_grid: AStarGrid2D
@onready var tile_map: TileMapLayer = $TileLayers/GroundLayer
@onready var camera : Camera2D = $Camera2D
var unit_selected: bool = false
var current_id_path: Array[Vector2i]
var currenty_selected_unit: Node2D


func _ready() -> void:
	astar_grid = AStarGrid2D.new()
	astar_grid.region = tile_map.get_used_rect()
	astar_grid.cell_size = Data.CELL_SIZE
	astar_grid.diagonal_mode = AStarGrid2D.DIAGONAL_MODE_NEVER
	astar_grid.update()
	currenty_selected_unit = $Characters/Player_Overworld



func _physics_process(_delta: float) -> void:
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

func open_shop(_shop_type: Enums.SettlementType):
	$CanvasLayer/UI/MenuUI.show()

func close_shop():
	$CanvasLayer/UI/MenuUI.hide()

func _on_settlement_menu_open_recruit_tab() -> void:
	$CanvasLayer/UI/RecruitmentTab.show()


func _on_settlement_menu_open_shop_tab() -> void:
	$CanvasLayer/UI/ShoppingTab.show()
