extends CharacterBody2D

func stop():
	$AnimatedSprite2D.play("stop")

func walk():
	$AnimatedSprite2D.play("walk")
