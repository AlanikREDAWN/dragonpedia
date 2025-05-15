extends TileMapLayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var used_water_tiles = get_used_cells_by_id(0)
	print(used_water_tiles)
	
	print(map_to_local(used_water_tiles[0]))
	
	print($".".get_cell_atlas_coords(used_water_tiles[0][0], used_water_tiles[0][1]))


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
