extends Node

const TILE_SIZE = 16
const CELL_SIZE = Vector2(TILE_SIZE, TILE_SIZE)

var available_adventurers = {
	
}

func coord_to_tile_conversion(coords: Vector2i):
	var coord_con = Vector2i(int(coords.x/TILE_SIZE), int(coords.y/TILE_SIZE))
	coord_con.x += -1 if coords.x < 0 else 0
	coord_con.y += -1 if coords.y < 0 else 0
	return coord_con * TILE_SIZE
