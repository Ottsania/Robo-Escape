extends CharacterBody2D

var speed = 60

var left: bool
var future_position: Vector2
var target_position: Vector2

var conveying: bool = false
var in_danger: bool = false

var one: float
var two: float
var three: float
var four: float

func _ready():
	Glo.connect("conveyor_move", crate_move)
	Glo.connect("crusher_attack", crushed)
	Glo.connect("crate_consumed", crate_burnt)

func _physics_process(_delta: float) -> void:
	
	if conveying:
		target_position = (future_position - global_position).normalized()
		velocity = target_position * speed
		move_and_slide()
	
	if position.distance_to(future_position) < 1:
		conveying = false

func crate_move():
	#await get_tree().create_timer(0.05).timeout
	conveying = true
	if left:
		future_position.x = global_position.x + 200
		future_position.y = global_position.y
	
	elif !left:
		future_position.x = global_position.x - 200
		future_position.y = global_position.y


func _on_boss_detector_in_danger() -> void:
	in_danger = true


func _on_boss_detector_out_of_danger() -> void:
	in_danger = false

func crushed():
	if in_danger:
		#don't like this, crushing boxes should be good for the crusher, thats why its there
		queue_free()
		Glo.scrap_crushed.emit()

func crate_burnt():
	queue_free()
