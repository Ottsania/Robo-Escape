extends Area2D

signal enemy_present
#signal no_enemy

var near_enemy: bool = false

func _physics_process(_delta: float) -> void:
	var overlapping_enemies = get_overlapping_bodies()
	if overlapping_enemies.is_empty():
		if near_enemy:
			near_enemy = false
	#		no_enemy.emit()
	
	else:
		for enemy in overlapping_enemies:
			#if enemy.has_method("boss_turn"):
			if !near_enemy:
				near_enemy = true
				enemy_present.emit()
