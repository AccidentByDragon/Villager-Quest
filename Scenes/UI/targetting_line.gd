extends Line2D

func setup(start: Button, end: Button, battle_scene: Control):
	add_point(Vector2(start.global_position.x + 130,start.global_position.y+65.0), 0)
	add_point(Vector2(end.global_position.x,end.global_position.y+65.0), 1)
	battle_scene.add_child(self)
