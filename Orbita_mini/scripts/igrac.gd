extends CharacterBody2D

func _physics_process(_delta):
	# Igrač se kreće strelicama i ostaje unutar ekrana.
	var smjer = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = smjer * 220
	move_and_slide()
	position.x = clamp(position.x, 28, 772)
	position.y = clamp(position.y, 85, 448)
