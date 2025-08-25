extends CharacterBody2D

var speed: int = 60

var future_position: Vector2
var target_position: Vector2

#var end_move_test: bool = false

var special_move: bool = false
var variation: String = ""

func _ready() -> void:
	Glo.connect('victim_move', victim_movement)
	Glo.connect("player_crushed", victim_crushed)
	#Glo.connect("special_move", unique_move)
	$AnimatedSprite2D.flip_h = true

func victim():
	pass

func _physics_process(_delta: float) -> void:
	#var direction: Vector2 = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	#velocity = direction * speed
	#move_and_slide()
	
	if Glo.moving:
		#if Glo.player_turn:# || variation == "boss_1_reached":
		$AnimatedSprite2D.play('walk')
		target_position = (future_position - position).normalized()
		velocity = target_position * speed
		move_and_slide()
		
		if Glo.player_turn:# || variation == "boss_1_reached":
			if position.x < future_position.x:
				$AnimatedSprite2D.flip_h = true
			else:
				$AnimatedSprite2D.flip_h = false
		
		if position.distance_to(future_position) < 1:
			Glo.moving = false
			Glo.victim_end_move.emit()
			
			#if variation == "level_1_exit":
			#	Glo.exit_reached.emit()
			#	variation = ""
			
			#elif variation == "boss_1_reached":
			#	Glo.boss_1_reached.emit()
			#	variation = ""
			
			#elif variation == "into_fire":
			#	variation = ""
			#	Glo.health -= 1
			
			#elif conveyor_move:
			#	conveyor_move = false
			#	Glo.conveyor_move_finished.emit()
	
	else:
		$AnimatedSprite2D.play('stay')
	
	
	#if moving:
	#	t += delta * 0.4
	#	position.lerp(future_position,t)

	#	if position == future_position:
	#		moving = false
	#	
	#	elif t >= 1:
	#		t = 1
	#		moving = false
	
	#while moving:
	#	t += delta * 0.4
	#	position = lerp(current_position, future_position, t)
		
	#	if t >= 1:
	#		t = 1
	#		moving = false
	
	

func victim_movement(destination):
	Glo.moving = true
	#end_move_test = false
	future_position.x = destination.x
	future_position.y = destination.y - 15
	
	#position.x = destination.x
	#position.y = destination.y - 15

func victim_crushed():
	if Glo.health > 0:
		hide()
		await get_tree().create_timer(1).timeout
		show()
	else:
		hide()

func unique_move(condition):
	special_move = true
	variation = condition

#func conveyor_push():
#	conveyor_move = true
