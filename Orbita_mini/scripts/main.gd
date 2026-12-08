extends Node2D

var bodovi = 0
var kraj = false

func _ready():
	# Na početku čekamo klik na Igraj.
	get_tree().paused = true
	$Izbornik/Gumb.pressed.connect(igraj)
	for kristal in $Kristali.get_children():
		kristal.pokupljen.connect(pokupi)
	$Dron.body_entered.connect(sudar)

func igraj():
	$Izbornik.hide()
	get_tree().paused = false
	if kraj:
		get_tree().reload_current_scene()

func pokupi():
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
