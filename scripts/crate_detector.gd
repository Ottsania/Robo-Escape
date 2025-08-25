#extends Area2D
#
#signal crate_consumed
##signal no_enemy
#
#var spotted_crate: bool = false
#
#func _physics_process(_delta: float) -> void:
	#var overlapping_enemies = get_overlapping_bodies()
	#if overlapping_enemies.is_empty():
		#if spotted_crate:
			#spotted_crate = false
	##		no_enemy.emit()
	#
	#else:
		#for enemy in overlapping_enemies:
			##if enemy.has_method("boss_turn"):
			#if !spotted_crate:
				#spotted_crate = true
				#crate_consumed.emit()
