extends Node

var deck_counter = 0
var hand_size = 0
var i = 0
#var t = 0

var total_deck: Array = ["Move","Move","Move","Move","Move","Prepare","Cycle","Cycle","Cycle","Zoom","Zoom","Refresh","Conserve Power"]
var current_deck: Array

var total_combat_deck: Array = ["Move","Move","Move","Fetch","Fetch"]
var current_combat_deck: Array

var left_choice: String
var right_choice: String

func _ready():
	$"Boss Map 1/Conveyor2/AnimatedSprite2D".flip_h = true
	$"Boss Map 1/Conveyor2/AnimatedSprite2D".stop()
	$"Boss Map 1/Conveyor/AnimatedSprite2D".stop()
	
	Glo.connect("move", move_played)
	Glo.connect("zoom", zoom_played)
	Glo.connect("cycle", cycle_played)
	Glo.connect("refresh", refresh_played)
	Glo.connect("fetch", fetch_played)
	Glo.connect("copy", copy_played)
	Glo.connect("update", update_played)
	Glo.connect("prepare", prepare_played)
	Glo.connect("download", download_played)
	
	Glo.connect("left_choice", left_selection)
	Glo.connect("right_choice", right_selection)
	
	Glo.connect("exit_reached", at_exit)
	Glo.connect("boss_1_reached", first_boss_reached)
	Glo.connect("conveyor_move_finished", boss_1_victim_turn)
	
	draw_cards(5)

func draw_cards(draw_count):
	i = 0
	
	Glo.player_turn = false
	await get_tree().create_timer(1).timeout
	Glo.player_turn = true
	
	if deck_counter >= current_deck.size():
		redraw_deck()
	if !$UI/Cards/Card6.is_visible() && i < draw_count:
		$UI/Cards/Card6/Label.text = current_deck[deck_counter]
		$UI/Cards/Card6.card_type = current_deck[deck_counter]
		deck_counter += 1
		$UI/Cards/Card6.show()
		$UI/Cards/Card6.usable = true
		i += 1
		
		
	if deck_counter >= current_deck.size():
		redraw_deck()
	if !$UI/Cards/Card7.is_visible() && i < draw_count:
		$UI/Cards/Card7/Label.text = current_deck[deck_counter]
		$UI/Cards/Card7.card_type = current_deck[deck_counter]
		deck_counter += 1
		$UI/Cards/Card7.show()
		$UI/Cards/Card7.usable = true
		i += 1
		
	if deck_counter >= current_deck.size():
		redraw_deck()
	if !$UI/Cards/Card5.is_visible() && i < draw_count:
		$UI/Cards/Card5/Label.text = current_deck[deck_counter]
		$UI/Cards/Card5.card_type = current_deck[deck_counter]
		deck_counter += 1
		$UI/Cards/Card5.show()
		$UI/Cards/Card5.usable = true
		i += 1
		
		
	if deck_counter >= current_deck.size():
		redraw_deck()
	if !$UI/Cards/Card8.is_visible() && i < draw_count:
		$UI/Cards/Card8/Label.text = current_deck[deck_counter]
		$UI/Cards/Card8.card_type = current_deck[deck_counter]
		deck_counter += 1
		$UI/Cards/Card8.show()
		$UI/Cards/Card8.usable = true
		i += 1
		
	if deck_counter >= current_deck.size():
		redraw_deck()
	if !$UI/Cards/Card4.is_visible() && i < draw_count:
		$UI/Cards/Card4/Label.text = current_deck[deck_counter]
		$UI/Cards/Card4.card_type = current_deck[deck_counter]
		deck_counter += 1
		$UI/Cards/Card4.show()
		$UI/Cards/Card4.usable = true
		i += 1
		
	if deck_counter >= current_deck.size():
		redraw_deck()
	if !$UI/Cards/Card9.is_visible() && i < draw_count:
		$UI/Cards/Card9/Label.text = current_deck[deck_counter]
		$UI/Cards/Card9.card_type = current_deck[deck_counter]
		deck_counter += 1
		$UI/Cards/Card9.show()
		$UI/Cards/Card9.usable = true
		i += 1
		
	if deck_counter >= current_deck.size():
		redraw_deck()
	if !$UI/Cards/Card3.is_visible() && i < draw_count:
		$UI/Cards/Card3/Label.text = current_deck[deck_counter]
		$UI/Cards/Card3.card_type = current_deck[deck_counter]
		deck_counter += 1
		$UI/Cards/Card3.show()
		$UI/Cards/Card3.usable = true
		i += 1
		
	if deck_counter >= current_deck.size():
		redraw_deck()
	if !$UI/Cards/Card10.is_visible() && i < draw_count:
		$UI/Cards/Card10/Label.text = current_deck[deck_counter]
		$UI/Cards/Card10.card_type = current_deck[deck_counter]
		deck_counter += 1
		$UI/Cards/Card10.show()
		$UI/Cards/Card10.usable = true
		i += 1
		
	if deck_counter >= current_deck.size():
		redraw_deck()
	if !$UI/Cards/Card2.is_visible() && i < draw_count:
		$UI/Cards/Card2/Label.text = current_deck[deck_counter]
		$UI/Cards/Card2.card_type = current_deck[deck_counter]
		deck_counter += 1
		$UI/Cards/Card2.show()
		$UI/Cards/Card2.usable = true
		i += 1
		
	if deck_counter >= current_deck.size():
		redraw_deck()
	if !$UI/Cards/Card.is_visible() && i < draw_count:
		$UI/Cards/Card/Label.text = current_deck[deck_counter]
		$UI/Cards/Card.card_type = current_deck[deck_counter]
		deck_counter += 1
		$UI/Cards/Card.show()
		$UI/Cards/Card.usable = true
		i += 1

func hide_cards():
	$UI/Cards/Card.hide()
	$UI/Cards/Card2.hide()
	$UI/Cards/Card3.hide()
	$UI/Cards/Card4.hide()
	$UI/Cards/Card5.hide()
	$UI/Cards/Card6.hide()
	$UI/Cards/Card7.hide()
	$UI/Cards/Card8.hide()
	$UI/Cards/Card9.hide()
	$UI/Cards/Card10.hide()

func _on_end_turn_pressed() -> void:
	if !Glo.decision_making && !Glo.moving && Glo.player_turn && !Glo.level == 3:
		Glo.emit_signal('victim_end_turn')
		Glo.energy = 3
		Glo.movement = 0
		hide_cards()
		draw_cards(5)
	
	elif !Glo.decision_making && !Glo.moving && Glo.player_turn && Glo.level == 3:
		Glo.player_turn = false
		hide_cards()
		Glo.movement = 0
		var r = randi_range(1,4)
		if r == 1:
			Glo.one.emit()
		elif r == 2:
			Glo.two.emit()
		elif r == 3:
			Glo.three.emit()
		elif r == 4:
			Glo.four.emit()
		Glo.conveyor_move.emit()
		$"Boss Map 1/Conveyor2/AnimatedSprite2D".play()
		$"Boss Map 1/Conveyor/AnimatedSprite2D".play()
		await get_tree().create_timer(3.35).timeout
		$"Boss Map 1/Conveyor2/AnimatedSprite2D".stop()
		$"Boss Map 1/Conveyor/AnimatedSprite2D".stop()
		Glo.conveyor_move_finished.emit()

func redraw_deck():
	deck_counter = 0
	current_deck = total_deck
	current_deck.shuffle()

func move_played():
	Glo.movement += 1
	

func zoom_played():
	Glo.movement += 2

func cycle_played():
	draw_cards(2)

func fetch_played():
	$UI/Cards/PickLeft/Label.text = "Zoom"
	left_choice = "Zoom"
	$UI/Cards/PickLeft.show()
	$UI/Cards/PickLeft.usable = true
	
	$UI/Cards/PickRight/Label.text = "Prepare"
	right_choice = "Prepare"
	$UI/Cards/PickRight.show()
	$UI/Cards/PickRight.usable = true
		
	Glo.decision_making = true

func copy_played():
	$UI/Cards/PickLeft/Label.text = "Zoom"
	left_choice = "Zoom"
	$UI/Cards/PickLeft.show()
	$UI/Cards/PickLeft.usable = true
	
	$UI/Cards/PickRight/Label.text = "Prepare"
	right_choice = "Prepare"
	$UI/Cards/PickRight.show()
	$UI/Cards/PickRight.usable = true
		
	Glo.decision_making = true

func download_played():
	$UI/Cards/PickLeft/Label.text = "Zoom"
	left_choice = "Zoom"
	$UI/Cards/PickLeft.show()
	$UI/Cards/PickLeft.usable = true
	
	$UI/Cards/PickRight/Label.text = "Prepare"
	right_choice = "Prepare"
	$UI/Cards/PickRight.show()
	$UI/Cards/PickRight.usable = true
		
	Glo.decision_making = true

func update_played():
	pass

func prepare_played():
	Glo.discarding += 1
	Glo.active_card = "prepare"

func refresh_played():
	var counter = 0
	if $UI/Cards/Card.is_visible(): counter += 1
	if $UI/Cards/Card2.is_visible(): counter += 1
	if $UI/Cards/Card3.is_visible(): counter += 1
	if $UI/Cards/Card4.is_visible(): counter += 1
	if $UI/Cards/Card5.is_visible(): counter += 1
	if $UI/Cards/Card6.is_visible(): counter += 1
	if $UI/Cards/Card7.is_visible(): counter += 1
	if $UI/Cards/Card8.is_visible(): counter += 1
	if $UI/Cards/Card9.is_visible(): counter += 1
	if $UI/Cards/Card10.is_visible(): counter += 1
	hide_cards()
	draw_cards(counter)

func left_selection():
	if !Glo.moving:
		if left_choice == "Zoom":
			total_deck.append(left_choice)
			Glo.decision_making = false
	
		elif left_choice == "Proceed":
			proceed()
			Glo.decision_making = false

func right_selection():
	if !Glo.moving:
		if right_choice == "Prepare":
			total_deck.append(right_choice)
			Glo.decision_making = false
	
		elif right_choice == "Stay":
			Glo.decision_making = false


func _process(_delta):
	
	#movement UI
	if Glo.movement == 0:
		$UI/Movement/Movement1.hide()
		$UI/Movement/Movement2.hide()
		$UI/Movement/Movement3.hide()
		$UI/Movement/Movement4.hide()
		$UI/Movement/Movement5.hide()
	
	if Glo.movement == 1:
		$UI/Movement/Movement1.show()
		$UI/Movement/Movement2.hide()
		$UI/Movement/Movement3.hide()
		$UI/Movement/Movement4.hide()
		$UI/Movement/Movement5.hide()
	
	if Glo.movement == 2:
		$UI/Movement/Movement1.show()
		$UI/Movement/Movement2.show()
		$UI/Movement/Movement3.hide()
		$UI/Movement/Movement4.hide()
		$UI/Movement/Movement5.hide()
	
	if Glo.movement == 3:
		$UI/Movement/Movement1.show()
		$UI/Movement/Movement2.show()
		$UI/Movement/Movement3.show()
		$UI/Movement/Movement4.hide()
		$UI/Movement/Movement5.hide()
	
	if Glo.movement == 4:
		$UI/Movement/Movement1.show()
		$UI/Movement/Movement2.show()
		$UI/Movement/Movement3.show()
		$UI/Movement/Movement4.show()
		$UI/Movement/Movement5.hide()
	
	if Glo.movement == 5:
		$UI/Movement/Movement1.show()
		$UI/Movement/Movement2.show()
		$UI/Movement/Movement3.show()
		$UI/Movement/Movement4.show()
		$UI/Movement/Movement5.show()
	
	
	if Glo.active_card == "prepare" && Glo.discarding == 0:
		Glo.active_card = "none"
		var count: int = 0
		
		if $UI/Cards/Card.is_visible():
			$UI/Cards/Card.cost_reduction += 1
			count += 1
		
		if $UI/Cards/Card2.is_visible():
			if count < 2:
				$UI/Cards/Card2.cost_reduction += 1
				count += 1
		
		if $UI/Cards/Card3.is_visible():
			if count < 2:
				$UI/Cards/Card3.cost_reduction += 1
				count += 1
		
		if $UI/Cards/Card4.is_visible():
			if count < 2:
				$UI/Cards/Card4.cost_reduction += 1
				count += 1
		
		if $UI/Cards/Card5.is_visible():
			if count < 2:
				$UI/Cards/Card5.cost_reduction += 1
				count += 1
		
		if $UI/Cards/Card6.is_visible():
			if count < 2:
				$UI/Cards/Card6.cost_reduction += 1
				count += 1
		
		if $UI/Cards/Card7.is_visible():
			if count < 2:
				$UI/Cards/Card7.cost_reduction += 1
				count += 1
		
		if $UI/Cards/Card8.is_visible():
			if count < 2:
				$UI/Cards/Card8.cost_reduction += 1
				count += 1
		
		if $UI/Cards/Card9.is_visible():
			if count < 2:
				$UI/Cards/Card9.cost_reduction += 1
				count += 1
		
		if $UI/Cards/Card10.is_visible():
			if count < 2:
				$UI/Cards/Card10.cost_reduction += 1
				count += 1

func at_exit():
	$UI/Cards/PickLeft/Label.text = "Proceed"
	left_choice = "Proceed"
	$UI/Cards/PickLeft.show()
	$UI/Cards/PickLeft.usable = true
	
	$UI/Cards/PickRight/Label.text = "Stay"
	right_choice = "Stay"
	$UI/Cards/PickRight.show()
	$UI/Cards/PickRight.usable = true
		
	Glo.decision_making = true

func proceed():
	Glo.player_turn = false
	Glo.emit_signal('victim_move',Vector2(2319,125))
	#Glo.emit_signal('special_move', "boss_1_reached")
	hide_cards()
	$UI/EndTurn.hide()
	Glo.level = 3
	await get_tree().create_timer(20.0).timeout
	$Map1/Camera2D.enabled = false
	$Victim/Camera2D.enabled = true
	#may follow the robot rolling between rooms in the future
	#await get_tree().create_timer(5.0).timeout
	Glo.emit_signal("boss_1_reached")

func first_boss_reached():
	$Victim/Camera2D.enabled = false
	$"Boss Map 1/Camera2D".enabled = true
	#$"Boss Map 1/Camera2D".position = Vector2(50,392)
	#$"Boss Map 1/Camera2D".position = Vector2(547,246)
	draw_cards(5)
	Glo.energy = 3
	Glo.movement = 0
	$UI/EndTurn.show()
	#Glo.boss_1 = true
	

func boss_1_victim_turn():
	draw_cards(5)
	Glo.energy = 3
	await get_tree().create_timer(1).timeout
	Glo.player_turn = true
	
	
