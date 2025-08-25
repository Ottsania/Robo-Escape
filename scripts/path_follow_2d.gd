extends PathFollow2D

@export var path: int
@export var delay: int

var t: float
var current: float = 0
var destination: float = 0

var path101 = [77.15, 179.5, 281.8, 411.4, 526.8, 630.2, 741.2, 859.6, 984.8, 1111.4, 1229.8, 1310.58, 1400]
var path102 = [77.95, 227.95, 328.4, 484.35, 596.7, 738.9, 850.54, 961.79, 1070.64, 1204.64, 1272]
var path103 = [78.9, 228.9, 378.85, 528.9, 678.9, 828.9, 979.45, 1130.05, 1200]
var path104 = [78, 228, 323.4, 441.8, 552.55, 672, 752, 871.9, 991.8, 1069.45, 1222.17, 1290]
var path105 = [77, 178.8, 260, 372.55, 473.37, 581.12, 679.92, 786.37, 912.07, 1019.22, 1112.17, 1202.77, 1289.92, 1360]

var count: int = 0



func _ready() -> void:
	Glo.connect("victim_end_turn", enemy_move)
	progress = 0
	
	Glo.connect("boss_1_reached", enemy_rush)

func enemy_move():
	if delay == 0:
		if path == 101 && count <= 12:
			destination = path101[count]
			$"Enemy Robot".walk()
			if count <= 11: count += 1
		
		elif path == 102 && count <= 10:
			destination = path102[count]
			$"Enemy Robot".walk()
			if count <= 9: count += 1
		
		elif path == 103 && count <= 8:
			destination = path103[count]
			$"Enemy Robot".walk()
			if count <= 7: count += 1
		
		elif path == 104 && count <= 11:
			destination = path104[count]
			$"Enemy Robot".walk()
			if count <= 10: count += 1
		
		elif path == 105 && count <= 13:
			destination = path105[count]
			$"Enemy Robot".walk()
			if count <= 12: count += 1
	
	else:
		delay -= 1

func _process(delta):
	
	t = delta * 80
	
	if progress <= destination:
		progress += t
	else:
		$"Enemy Robot".stop()
	
	if Glo.level > 1:
		if path >= 101 || path <= 105:
			enemy_rush()
	

func enemy_rush():
	$"Enemy Robot".walk()
	await get_tree().create_timer(delay).timeout
	
	if path == 101:
		destination = path101[-1]
	elif path == 102:
		destination = path102[-1]
	elif path == 103:
		destination = path103[-1]
	elif path == 104:
		destination = path104[-1]
	elif path == 105:
		destination = path105[-1]
		
