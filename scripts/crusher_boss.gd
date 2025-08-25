extends CharacterBody2D

var speed = 150
var energy = 300

var crusher_turn: bool = false
var active: bool = true

var preparing: bool = false
#var attacking: bool = false

var scrapped: bool = false
var victimised: bool = false

@onready var victim = get_node("/root/Main/Victim")

func _ready():
	Glo.connect("conveyor_move", unscrap)
	Glo.connect("conveyor_move_finished", boss_turn)
	Glo.connect("boss_1_reached", first_boss_reached)
	Glo.connect("scrap_crushed", get_scrapped)
	Glo.connect("crate_consumed", crate_burnt)

func _physics_process(_delta: float) -> void:
	
	if active:
		if crusher_turn:
			var direction = global_position.direction_to(victim.global_position)
			velocity = direction * speed
			move_and_slide()
	
		if preparing: #|| attacking:
			$Nodebox/CollisionShape2D.disabled = false
		else:
			$Nodebox/CollisionShape2D.disabled = true
	
		var overlapping_enemies = $Sightbox.get_overlapping_bodies()
		for enemy in overlapping_enemies:
			if enemy.has_method("victim"):
				preparing = true

func boss_turn():
	energy -= 10
	
	if preparing && active:
		$AnimatedSprite2D.play("down")
		#attacking = true
		Glo.crusher_attack.emit()
		energy -= 10
		await get_tree().create_timer(0.05).timeout
		if scrapped && !victimised:
			Glo.boss_1_hurt.emit()
		await get_tree().create_timer(0.95).timeout
		if !scrapped:
			$AnimatedSprite2D.play("up")
			#attacking = false
		elif scrapped && victimised:
			$AnimatedSprite2D.play("up")
			scrapped = false
			victimised = false
		
		preparing = false
	
	
	elif !preparing && active:
		crusher_turn = true
		await get_tree().create_timer(1).timeout
		crusher_turn = false
	
func first_boss_reached():
	active = true

func get_scrapped():
	scrapped = true
	energy -= 20

func unscrap():
	if victimised:
		victimised = false
	
	if scrapped:
		scrapped = false
		$AnimatedSprite2D.play("up")
		#attacking = false

func victim_crushed():
	victimised = true

func crate_burnt():
	energy += 50
