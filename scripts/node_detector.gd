extends Area2D

#signal enemy_present
#signal no_enemy

var crate_burnt: bool = false

func _physics_process(_delta: float) -> void:
	var overlapping_enemies = get_overlapping_areas()
	if overlapping_enemies.is_empty():
		if crate_burnt:
			crate_burnt = false
	#		no_enemy.emit()
	
	else:
		for enemy in overlapping_enemies:
			if enemy.has_method("furnace_fire"):
				if !crate_burnt:
					crate_burnt = true
					Glo.crate_consumed.emit()
					print("hsdg")
