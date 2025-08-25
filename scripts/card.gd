extends Sprite2D

@export var upsizable: bool = true

var usable: bool = false
var upsized: bool = false

@export var card_type: String

var cost_reduction: int = 0

func _ready():
	Glo.connect("left_choice", choices)
	Glo.connect("right_choice", choices)
	
	Glo.connect("victim_end_turn", end_turn)

func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			if is_pixel_opaque(get_local_mouse_position()) && usable:
				
				if !Glo.decision_making && !Glo.discarding && !Glo.moving && Glo.player_turn:
					if card_type == "Move":
						move()
					
					if card_type == "Zoom":
						zoom()
				
					elif card_type == "Cycle":
						cycle()
				
					elif card_type == "Fetch":
						fetch()
					
					elif card_type == "Copy":
						copy()
					
					elif card_type == "Download":
						download()
					
					elif card_type == "Debug":
						debug()
				
					elif card_type == "Prepare":
						prepare()
					
					elif card_type == "Refresh":
						refresh()
				
				else:
					if card_type == "Left":
						decision("left")
				
					if card_type == "Right":
						decision("right")
					
					if Glo.discarding:
						hide()
						usable = false
						Glo.discarding -= 1

func _process(_delta):
	if is_pixel_opaque(get_local_mouse_position()):
		
		if !upsized && upsizable:
			scale = Vector2(3,3)
			upsized = true
			global_position.y = position.y - 20
	
	else:
		
		if upsized && upsizable:
			scale = Vector2(2,2)
			upsized = false
			position.y = position.y + 20

func move():
	if Glo.energy >= (1 - cost_reduction):
		Glo.energy -= (1 - cost_reduction)
		hide()
		usable = false
		cost_reduction = 0
		Glo.emit_signal("move")

func zoom():
	if Glo.energy >= (2 - cost_reduction):
		Glo.energy -= (2 - cost_reduction)
		hide()
		usable = false
		cost_reduction = 0
		Glo.emit_signal("zoom")

func cycle():
	if Glo.energy >= (1 - cost_reduction):
		Glo.energy -= (1 - cost_reduction)
		hide()
		usable = false
		cost_reduction = 0
		Glo.emit_signal("cycle")

func refresh():
	if Glo.energy >= (1 - cost_reduction):
		Glo.energy -= (1 - cost_reduction)
		hide()
		usable = false
		cost_reduction = 0
		Glo.emit_signal("refresh")

func fetch():
	if Glo.energy >= (2 - cost_reduction):
		Glo.energy -= (2 - cost_reduction)
		hide()
		usable = false
		cost_reduction = 0
		Glo.emit_signal("fetch")

func copy():
	if Glo.energy >= (2 - cost_reduction):
		Glo.energy -= (2 - cost_reduction)
		hide()
		usable = false
		cost_reduction = 0
		Glo.emit_signal("train")

func download():
	if Glo.energy >= (2 - cost_reduction):
		Glo.energy -= (2 - cost_reduction)
		hide()
		usable = false
		cost_reduction = 0
		Glo.emit_signal("train")

func debug():
	if Glo.energy >= (2 - cost_reduction):
		Glo.energy -= (2 - cost_reduction)
		hide()
		usable = false
		cost_reduction = 0
		Glo.emit_signal("train")

func prepare():
	if Glo.energy >= (1 - cost_reduction):
		Glo.energy -= (1 - cost_reduction)
		hide()
		usable = false
		cost_reduction = 0
		Glo.emit_signal("prepare")



func decision(choice):
	hide()
	usable = false
	if choice == "left":
		Glo.emit_signal("left_choice")
	elif choice == "right":
		Glo.emit_signal("right_choice")

func choices():
	if scale == Vector2(6,6):
		hide()
		usable = false

func end_turn():
	cost_reduction = 0
