extends Node2D

var bodovi = 0
var brzina_drona = 100
var kraj = false

func _ready():
	# Na početku čekamo klik na Igraj.
	get_tree().paused = true
	$Izbornik/Gumb.pressed.connect(igraj)
	for kristal in $Kristali.get_children():
		kristal.body_entered.connect(pokupi.bind(kristal))
	$Dron.body_entered.connect(sudar)

func igraj():
	$Izbornik.hide()
	get_tree().paused = false
	if kraj:
		get_tree().reload_current_scene()

func _physics_process(delta):
	# Igrač se kreće strelicama i ostaje unutar ekrana.
	var smjer = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	$Igrac.velocity = smjer * 220
	$Igrac.move_and_slide()
	$Igrac.position.x = clamp($Igrac.position.x, 28, 772)
	$Igrac.position.y = clamp($Igrac.position.y, 85, 448)

	# Dron mijenja smjer na krajevima staze.
	$Dron.position.y += brzina_drona * delta
	if $Dron.position.y >= 410:
		brzina_drona = -100
	elif $Dron.position.y <= 125:
		brzina_drona = 100

func pokupi(_igrac, kristal):
	kristal.queue_free()
	bodovi += 1
	$Brojac.text = "Kristali   " + str(bodovi) + " / 3"
	if bodovi == 3:
		zavrsi("Pobjeda!")

func sudar(_igrac):
	zavrsi("Kraj igre")

func zavrsi(poruka):
	kraj = true
	$Izbornik/Naslov.text = poruka
	$Izbornik/Uputa.text = "Skupljeni kristali   " + str(bodovi) + " / 3"
	$Izbornik/Gumb.text = "Početni ekran"
	$Izbornik.show()
	get_tree().paused = true

func _unhandled_input(event):
	if event.is_action_pressed("ui_cancel") and not $Izbornik.visible:
		$Izbornik/Naslov.text = "Pauza"
		$Izbornik/Gumb.text = "Nastavi"
		$Izbornik.show()
		get_tree().paused = true
