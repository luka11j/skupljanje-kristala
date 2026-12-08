extends Area2D

var brzina_drona = 100

func _physics_process(delta):
	# Dron mijenja smjer na krajevima staze.
	position.y += brzina_drona * delta
	if position.y >= 410:
		brzina_drona = -100
	elif position.y <= 125:
		brzina_drona = 100
