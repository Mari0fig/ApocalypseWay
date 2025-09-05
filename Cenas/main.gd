extends Node

var cena_carros = preload("res://Cenas/carros.tscn")
var pistas_rapidas_y = [104, 272, 488]
var pistas_lentas_y = [160, 216, 324, 384, 438, 544, 600]
var score = 0


func _ready() -> void:
	$Hud/placar.text = str(score)
	$Hud/mensagem.text = " "
	$Hud/Button.hide()
	$AudioTema.play()

func _on_timer_carros_fast_timeout() -> void:
	var carro = cena_carros.instantiate()
	add_child(carro)
	var pista_y = pistas_rapidas_y[randi_range(0, pistas_rapidas_y.size() - 1)]
	carro.position = Vector2(-10, pista_y)
	carro.set_linear_velocity(Vector2(randi_range(700, 710), 0))
	carro.set_linear_damp(0)


func _on_timer_carros_slow_timeout() -> void:
	var carro = cena_carros.instantiate()
	add_child(carro)
	var pista_y = pistas_lentas_y[randi_range(0, pistas_lentas_y.size() - 1)]
	carro.position = Vector2(-10, pista_y)
	carro.set_linear_velocity(Vector2(randi_range(410, 430), 0))
	carro.set_linear_damp(0)


func _on_player_pontua() -> void:
	if score <= 10:
		score += 1
		$Hud/placar.text = str(score)
		$AudoPonto.play()
	if score == 10:
		$Hud/mensagem.text = "You won!"
		$Hud/Button.show()
		$TimerCarrosFast.stop()
		$TimerCarrosSlow.stop()
		$AudioTema.stop()
		$AudioVitoria.play()
		$Player.speed = 10
		
func _on_hud_reinicia() -> void:
	get_tree().reload_current_scene()
