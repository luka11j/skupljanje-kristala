extends Area2D

signal pokupljen

func _ready():
	body_entered.connect(pokupi)

func pokupi(tijelo):
	if tijelo is CharacterBody2D:
		pokupljen.emit()
		queue_free()
