extends Area2D

@export var spawner_level: int

@export var robot_count: int = 0

func _ready() -> void:
	Glo.connect("victim_end_turn", spawn_robot)



func spawn_robot():
	if spawner_level == Glo.level:
	
		const ROBOT = preload("res://scenes/enemy_robot.tscn")
		var new_robot = ROBOT.instantiate()
		new_robot.position = $Marker2D.position
		new_robot.count = (robot_count)#(robot_count + (100 * spawner_level))
		add_child(new_robot)
		#robot_count = robot_count + 1
		print("enemy_robot_spawned!")
