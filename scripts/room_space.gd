extends Sprite2D


@export var number: int
@export var victim: bool = false
@export var in_fire: bool = false

# normal tests
var in_range: bool = false
var color: String = "lblue"
var in_danger: bool = false
var enemy_present: bool = false
var enemy_almost_present: bool = false
var recently_hurt: bool = false
var hurt_check: bool = false

# boss 1 tests
var crusher_stuck: bool = false
var blocked: bool = false

func _ready() -> void:
	Glo.connect("victim_move", victim_moved)
	Glo.connect("crusher_attack", crusher_crush)
	Glo.connect("boss_1_reached", first_boss_reached)
	Glo.connect("conveyor_move",conveyor_push)
	Glo.connect("victim_push", victim_shoved)
	Glo.connect("conveyor_move_finished", fire_check)
	Glo.connect("boss_1_hurt", crusher_mistake)
	Glo.connect("victim_end_move",move_finished_checks)
	Glo.connect("victim_end_turn",end_turn_pressed)
	#Glo.connect("victim_start_turn",victim_turn_start)
	
	#if number >= 20 && number <= 24:
	#	$CrateDetector.set_collision_layer_value(15, true)

func _process(_delta):
	if victim && enemy_present && !recently_hurt && !Glo.moving:
		recently_hurt = true
		Glo.health -= 1
	#$Number.text = str(number)
	
	#if victim && color == "blue":
		#change_color("green")
		#color = "green"
	
	if !(number > 20 && number < 25):
		
		if enemy_almost_present:
			if enemy_present:
				if in_range:
					texture = load ('res://art/Red_Blue_Node.png')
				else:
					texture = load ('res://art/Red_Node.png')
			else:
				if in_range:
					texture = load ('res://art/Red_Light_Blue_Node.png')
				else:
					texture = load ('res://art/Red_Light_Blue_Node.png')
	
		else:
			
			if in_danger:
				$Label.text = "in danger"
				if victim:
					texture = load('res://art/Red_Green_Node.png')
				else:
					if in_range:
						texture = load('res://art/Red_Blue_Node.png')
					else:
						texture = load('res://art/Red_Light_Blue_Node.png')
			
			else:
				$Label.text = "not in danger"
				if victim:
					texture = load('res://art/Green_Node.png')
				else:
					if in_range:
						texture = load('res://art/Blue_Node.png')
					else:
						texture = load('res://art/Light_Blue_Node.png')
		
		#if color == "blue":
		#	texture = load('res://art/Blue_Node.png')
		#elif color == "lblue":
		#	texture = load('res://art/Light_Blue_Node.png')
		#elif color == "green":
		#	texture = load('res://art/Green_Node.png')
		
	
func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			if is_pixel_opaque(get_local_mouse_position()):
				
				if in_range && !victim && !Glo.moving && Glo.movement >= 1 && !Glo.decision_making && !blocked:
					Glo.emit_signal('victim_move',global_position)
					Glo.movement -= 1
					#change_color("green")
					#color = "green"
					victim = true
					Glo.moving = true
					#if number == 8:
					#	Glo.emit_signal('special_move', "level_1_exit")
					
					#elif (number > 9 && number < 21) || (number > 24 && number < 36):
					#	Glo.conveyor = true
					
					#elif (number > 20 && number < 25):
					#	Glo.emit_signal('special_move', "into_fire")
					
					#if !((number > 9 && number < 21) || (number > 24 && number < 36)):
					#	Glo.conveyor = false
					
					#if enemy_present
					
					
				
				#if number > 0 && number < 10:
				#	print("sprite " + str(number) + " pressed")
				
				#elif number > 10 || number < 0:
				#	print("out of bounds number error")
				#	print("oh no")

#func change_color(color_change):
#	var new_color = load('res://art/Large_Bubble_01.png')
#	
#	if color_change == "green":
#		new_color = load('res://art/Green_Node.png')
#	if color_change == "blue":
#		new_color = load('res://art/Blue_Node.png')
#	if color_change == "red":
#		new_color = load('res://art/Red_Node.png')
#	if color_change == "lblue":
#		new_color = load("res://art/Light_Blue_Node.png")
#	
#	texture = new_color

func victim_moved(_destination):
	
	if victim:
		#change_color("blue")
		victim = false
		#if in_range:
		#	color = "blue"
		#else:
		#	color = "lblue"


func _on_boss_detector_in_danger() -> void:
	if !(number > 20 && number < 25) && !in_danger:
		in_danger = true
	#print("in danger")


func _on_boss_detector_out_of_danger() -> void:
	if in_danger:
		in_danger = false
	#print("out_of_danger")


func _on_victim_detector_in_range() -> void:
	in_range = true
	#change_color("blue")
	#if !victim:
	#	color = "blue"


func _on_victim_detector_out_of_range() -> void:
	in_range = false
	#change_color("lblue")
	#if !victim:
	#	color = "lblue"

func crusher_crush():
	if in_danger:
		if victim:
			Glo.health -= 1
			Glo.player_crushed.emit()
		
		await get_tree().create_timer(0.1).timeout
		if crusher_stuck:
			blocked = true

func first_boss_reached():
	if victim:
		victim = false
	if number == 40:
		victim = true

func conveyor_push():
	if blocked:
		blocked = false
	
	
	if Glo.conveyor:
		if victim:
			if number > 24 && number < 36:
				await get_tree().create_timer(0.05).timeout
				victim = false
				if number == 25:
					Glo.emit_signal('victim_move', Vector2((global_position.x - 80), global_position.y))
					Glo.recently_burned = true
					#Glo.emit_signal('special_move', "into_fire")
				elif number == 26:
					Glo.emit_signal('victim_move', Vector2((global_position.x - 180), global_position.y))
					Glo.recently_burned = true
					#Glo.emit_signal('special_move', "into_fire")
				
				elif number != 25 || number != 26:
					Glo.emit_signal('victim_move', Vector2((global_position.x - 200), global_position.y))
				Glo.emit_signal('victim_push', (number - 2))
			
			
			elif number > 9 && number < 21:
				await get_tree().create_timer(0.05).timeout
				victim = false
				if number == 19:
					Glo.emit_signal('victim_move', Vector2((global_position.x + 180), global_position.y))
					Glo.recently_burned = true
					#Glo.emit_signal('special_move', "into_fire")
				elif number == 20:
					Glo.emit_signal('victim_move', Vector2((global_position.x + 80), global_position.y))
					Glo.recently_burned = true
					#Glo.emit_signal('special_move', "into_fire")
					
				
				elif number != 20 || number != 21:
					Glo.emit_signal('victim_move', Vector2((global_position.x + 200), global_position.y))
				Glo.emit_signal('victim_push', (number + 2))


			


#	if victim && number == 10:
#		Glo.emit_signal('victim_move',Vector2(global_position.x + 200,global_position.y))
#		victim = false
	
#	if victim && number == 11:
#		Glo.emit_signal('victim_move',Vector2(global_position.x - 200,global_position.y))
#		victim = false

func victim_shoved(new_number):
	if number == new_number:
		victim = true

func fire_check():
	if in_fire && victim && !recently_hurt:
		Glo.health -= 1
		await get_tree().create_timer(0.5).timeout
		recently_hurt = false
		
	else:
		if in_fire && victim && recently_hurt:
			recently_hurt = false

func crusher_mistake():
	crusher_stuck = true

#func enemy_check():
	#if enemy_present && victim && !Glo.recently_burned:
		#Glo.health -= 1
		#await get_tree().create_timer(0.5).timeout
		#Glo.recently_burned = false
		##this may cause issues
		#
	#else:
		#if enemy_present && victim && Glo.recently_burned:
			#Glo.recently_burned = false

func _on_enemy_detector_enemy_present() -> void:
	if !enemy_almost_present:
		enemy_almost_present = true
	else:
		enemy_present = true

func move_finished_checks():
	recently_hurt = false
	
	#if victim && !recently_hurt && (enemy_present || in_fire):
		#Glo.health -= 1
		#await get_tree().create_timer(0.5).timeout
		#recently_hurt = false
		
	#if victim && !enemy_present:
	#print("finished move")
	
	if victim:
		if number == 8:
			Glo.exit_reached.emit()
	
		if (number > 9 && number < 21) || (number > 24 && number < 36):
			Glo.conveyor = true
	
		if !((number > 9 && number < 21) || (number > 24 && number < 36)):
			Glo.conveyor = false
	
func end_turn_pressed():
	#print("recieved")
	await get_tree().create_timer(0.1).timeout
	recently_hurt = false
	
	#if enemy_present && victim:# && !Glo.recently_burned
		#Glo.health -= 1
		#recently_hurt = true
		#await get_tree().create_timer(0.5).timeout
		#Glo.recently_burned = false
		#this may cause issues
		
	#if !enemy_present && victim: #&& Glo.recently_burned:
	

#func victim_turn_start():
#	if enemy_present && victim && !recently_hurt:
#		Glo.health -= 1
		#await get_tree().create_timer(0.5).timeout
		#Glo.recently_burned = false
		#this may cause issues
		
#	else:
#		if enemy_present && victim && recently_hurt:
#			recently_hurt = false
	
	#if enemy_present && victim && !Glo.recently_burned:
		#Glo.health -= 1
		#await get_tree().create_timer(0.5).timeout
		#Glo.recently_burned = false
		##this may cause issues
		#
	#else:
		#if enemy_present && victim && Glo.recently_burned:
			#Glo.recently_burned = false
	
	
#func _on_enemy_detector_no_enemy() -> void:
#	enemy_present = false


#func _on_crate_detector_crate_consumed() -> void:
	#if number >= 20 && number <= 24:
		#Glo.crate_consumed.emit()
