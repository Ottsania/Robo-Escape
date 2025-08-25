extends Area2D

signal in_danger
signal out_of_danger

var near_enemy: bool = false

func _physics_process(_delta: float) -> void:
	var overlapping_enemies = get_overlapping_areas()
	if overlapping_enemies.is_empty():
		if near_enemy:
			near_enemy = false
			out_of_danger.emit()
	
	else:
		for enemy in overlapping_enemies:
			if enemy.has_method("boss_turn"):
				if !near_enemy:
					near_enemy = true
					in_danger.emit()
			
