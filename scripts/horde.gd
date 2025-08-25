extends Sprite2D

func _ready():
	Glo.connect("victim_end_turn", advance)

func advance():
	position.x += 100
