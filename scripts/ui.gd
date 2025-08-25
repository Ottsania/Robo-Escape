extends CanvasLayer

func _process(_delta: float) -> void:
	if Glo.energy == 3:
		$Energy/Energy1.texture = load("res://art/Blue_Node.png")
		$Energy/Energy2.texture = load("res://art/Blue_Node.png")
		$Energy/Energy3.texture = load("res://art/Blue_Node.png")
	elif Glo.energy == 2:
		$Energy/Energy1.texture = load("res://art/Blue_Node.png")
		$Energy/Energy2.texture = load("res://art/Blue_Node.png")
		$Energy/Energy3.texture = load("res://art/Red_Node.png")
	elif Glo.energy == 1:
		$Energy/Energy1.texture = load("res://art/Blue_Node.png")
		$Energy/Energy2.texture = load("res://art/Red_Node.png")
		$Energy/Energy3.texture = load("res://art/Red_Node.png")
	elif Glo.energy == 0:
		$Energy/Energy1.texture = load("res://art/Red_Node.png")
		$Energy/Energy2.texture = load("res://art/Red_Node.png")
		$Energy/Energy3.texture = load("res://art/Red_Node.png")
	
	
	#health UI
	if Glo.health == 0:
		$Health/Health1.texture = load("res://art/Red_Node.png")
		$Health/Health2.texture = load("res://art/Red_Node.png")
		$Health/Health3.texture = load("res://art/Red_Node.png")
	
	if Glo.health == 1:
		$Health/Health1.texture = load("res://art/Green_Node.png")
		$Health/Health2.texture = load("res://art/Red_Node.png")
		$Health/Health3.texture = load("res://art/Red_Node.png")
	
	if Glo.health == 2:
		$Health/Health1.texture = load("res://art/Green_Node.png")
		$Health/Health2.texture = load("res://art/Green_Node.png")
		$Health/Health3.texture = load("res://art/Red_Node.png")
	
	if Glo.health == 3:
		$Health/Health1.texture = load("res://art/Green_Node.png")
		$Health/Health2.texture = load("res://art/Green_Node.png")
		$Health/Health3.texture = load("res://art/Green_Node.png")
	
