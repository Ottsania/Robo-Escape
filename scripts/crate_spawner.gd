extends Area2D

@export var left: bool
@export var identifier: int

var random: int

var spawn_cooldown: bool = true


func _ready():
	Glo.connect("conveyor_move", spawn_crate)
	
	Glo.connect("one", one)
	Glo.connect("two", two)
	Glo.connect("three", three)
	Glo.connect("four", four)

func one():
	random = 1

func two():
	random = 2

func three():
	random = 3

func four():
	random = 4

func spawn_crate():
	if identifier == random:
		const CRATE = preload("res://scenes/scrap_crate.tscn")
		var new_crate = CRATE.instantiate()
		new_crate.position = $Marker2D.position
		new_crate.left = left
		add_child(new_crate)
	
	
	
	
