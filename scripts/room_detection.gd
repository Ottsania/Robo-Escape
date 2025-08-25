extends Area2D

signal in_range
signal out_of_range

var near_victim: bool = false

func _process(_delta):
	var overlapping_enemies = get_overlapping_areas()
	if overlapping_enemies.is_empty():
		if near_victim:
			near_victim = false
			out_of_range.emit()
	
	else:
		for enemy in overlapping_enemies:
			if enemy.has_method("victim"):
				if !near_victim:
					near_victim = true
					in_range.emit()
