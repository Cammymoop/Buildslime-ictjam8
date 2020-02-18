extends Entity

var desired_obj: int = 3

func set_desired_obj(obj: int) -> void:
	desired_obj = obj



func on_map_updated(x : int, y : int, index : int) -> void:
	if abs(x - tile_position.x) <= 1 and abs(y - tile_position.y) <= 1:
		on_local_map_update(x - tile_position.x, y - tile_position.y, index)

func on_local_map_update(x : int, y : int, index : int) -> void:
	print("hi local map update : " + str(index))
	if index == desired_obj:
		
		var text = "Thanks! That's exactly what I was looking for."
		var pause_screen = UI.get_pause_screen()
		pause_screen.show_quick_text(text)
		yield(pause_screen, "unpaused")
		
		set_map_cellv(tile_position + Vector2(x, y), 0) #take the thing
		queue_free()
