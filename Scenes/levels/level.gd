extends Node2D

var astar_grid: AStarGrid2D
@onready var tile_map = $TileLayers/GroundLayer
var unit_selected: bool = false
var current_id_path: Array[Vector2i]
var currenty_selected_unit: Node2D


func _ready() -> void:
	astar_grid = AStarGrid2D.new()
	astar_grid.region = tile_map.get_used_rect()
	astar_grid.cell_size = Data.CELL_SIZE
	astar_grid.diagonal_mode = AStarGrid2D.DIAGONAL_MODE_NEVER
	astar_grid.update()
	currenty_selected_unit = $Player

func _physics_process(_delta: float) -> void:
	get_input()
	if current_id_path.is_empty():
		return
	
	var target_position = tile_map.map_to_local(current_id_path.front())
	currenty_selected_unit.global_position = global_position.move_toward(target_position, 2)
	if currenty_selected_unit.global_position == target_position:
		current_id_path.pop_front()

func get_input():
	if Input.is_action_just_pressed("selected"):
		unit_selected = true
	if Input.is_action_just_pressed("move") and unit_selected == true:
		generate_path($Player)


func generate_path(selected_unit: Node2D):
	if selected_unit:
		var id_path = astar_grid.get_id_path(
			tile_map.local_to_map(selected_unit.position),
			tile_map.local_to_map(get_viewport().get_mouse_position())
		).slice(1)
		
		if id_path.is_empty() == false:
			current_id_path = id_path
