extends Node
## Testes de integração da Fase 2 (montanhas) com a cena real.
##
## Pega e larga pedras, inclina a gangorra, sobe a rampa até a cabra e confere a
## ficha. Os tempos de espera são em tempo real, com limite para não travar.

const MOUNTAIN_SCENE: PackedScene = preload("res://scenes/mountain_01.tscn")
const MOUNTAIN = preload("res://scripts/world/mountain.gd")
const WAIT_MS: int = 5000

var failures: Array[String] = []


func check(condition: bool, message: String) -> void:
	if not condition:
		failures.append(message)


## Instancia a fase e deixa o _ready rodar (modal de introdução aberto).
func _spawn_mountain() -> Node:
	Journal.persist = false
	Journal.reset()
	Game.transitions_enabled = false
	Game.last_requested = ""
	var mountain: Node = MOUNTAIN_SCENE.instantiate()
	get_tree().root.add_child(mountain)
	await get_tree().process_frame
	return mountain


## Equivale ao jogador clicar em "Começar" no modal de introdução.
func _close_intro(mountain: Node) -> void:
	mountain.intro_modal.start_button.pressed.emit()
	await get_tree().process_frame


func _wait_until(condition: Callable) -> bool:
	var started: int = Time.get_ticks_msec()
	while not condition.call() and Time.get_ticks_msec() - started < WAIT_MS:
		await get_tree().process_frame
	return condition.call()


func _stone_at(mountain: Node, home_x: float) -> Stone:
	for child: Node in mountain.get_children():
		if child is Stone and absf((child as Stone).home_position.x - home_x) < 1.0:
			return child as Stone
	return null


func _cleanup(mountain: Node) -> void:
	get_tree().paused = false
	mountain.queue_free()
	await get_tree().process_frame
	await get_tree().process_frame


func test_inicio_tem_quatro_pedras_na_margem() -> void:
	var mountain = await _spawn_mountain()
	await _close_intro(mountain)

	var count: int = 0
	var total_grams: float = 0.0
	var two_kg: int = 0
	for child: Node in mountain.get_children():
		if child is Stone:
			count += 1
			total_grams += (child as Stone).mass_grams
			if is_equal_approx((child as Stone).mass_grams, 2000.0):
				two_kg += 1
	check(count == 4, "a fase deve começar com 4 pedras (obtido: %d)" % count)
	check(is_equal_approx(total_grams, 4000.0), "as pedras devem somar 4 kg (obtido: %s g)" % total_grams)
	check(two_kg == 1, "deve haver exatamente uma pedra de 2 kg (obtido: %d)" % two_kg)

	await _cleanup(mountain)


func test_pegar_e_largar_no_chao_devolve_a_pedra_ao_mundo() -> void:
	var mountain = await _spawn_mountain()
	await _close_intro(mountain)
	var player = mountain.player
	var stone: Stone = _stone_at(mountain, 200.0)
	check(stone != null, "deve existir uma pedra leve em x = 200")
	if stone == null:
		await _cleanup(mountain)
		return

	await _wait_until(func() -> bool: return player.is_on_floor())
	player.pick_up(stone)
	check(player.carried == stone, "o jogador deve estar com a pedra na mão")
	check(stone.get_parent() == player, "a pedra deve seguir o jogador")

	player.drop()
	check(player.carried == null, "largar deve esvaziar as mãos")
	check(stone.get_parent() == mountain, "a pedra largada no chão deve voltar ao mundo")

	await _cleanup(mountain)


func test_peso_largado_na_tabua_levanta_o_lado_da_cabra() -> void:
	var mountain = await _spawn_mountain()
	await _close_intro(mountain)
	var player = mountain.player
	var seesaw: Seesaw = mountain.seesaw
	var heavy: Stone = _stone_at(mountain, 340.0)
	check(heavy != null and is_equal_approx(heavy.mass_grams, 2000.0), "deve existir uma pedra de 2 kg em x = 340")
	if heavy == null:
		await _cleanup(mountain)
		return

	# Sobre a parte da margem da tábua (x local negativo), no ponto em que o
	# jogador consegue ficar em pé.
	player.global_position = Vector2(960.0, 560.0)
	var on_floor: bool = await _wait_until(func() -> bool: return player.is_on_floor())
	check(on_floor, "o jogador deve pousar sobre a tábua")

	player.pick_up(heavy)
	player.drop()
	check(seesaw.stone_count() == 1, "a pedra deve ficar na tábua")
	check(heavy.get_parent() == seesaw, "a pedra deve ser filha da gangorra")
	check(seesaw.angle_deg > Seesaw.REST_DEG, "peso do lado da margem deve levantar o lado da cabra")

	await _cleanup(mountain)


func test_rampa_avisa_uma_vez_quando_alcanca_a_plataforma() -> void:
	var mountain = await _spawn_mountain()
	await _close_intro(mountain)
	var seesaw: Seesaw = mountain.seesaw
	var announcements: Array = [0]
	seesaw.ramp_ready.connect(func() -> void: announcements[0] += 1)

	# 2 kg + 500 g = 2,5 kg: ainda não basta. Com mais 1 kg (3,5 kg) a rampa chega.
	seesaw.add_stone(_stone_at(mountain, 340.0), -60.0)
	check(announcements[0] == 0, "2 kg sozinhos não devem liberar a rampa")
	seesaw.add_stone(_stone_at(mountain, 200.0), -100.0)
	check(announcements[0] == 0, "2,5 kg ainda não deve liberar a rampa")
	check(is_equal_approx(seesaw.margin_grams(), 2500.0), "o total da margem deve ser 2500 g")
	seesaw.add_stone(_stone_at(mountain, 480.0), -120.0)
	check(announcements[0] == 1, "3,5 kg do lado da margem deve liberar a rampa uma vez")
	check(seesaw.angle_deg >= Seesaw.RAMP_REACH_DEG, "a tábua deve estar na inclinação da rampa")

	# Peso do lado da cabra desconta: 3,5 kg - 500 g = 3 kg, e a rampa continua.
	seesaw.add_stone(_stone_at(mountain, 620.0), 80.0)
	check(announcements[0] == 1, "a rampa só deve ser anunciada uma vez")
	check(is_equal_approx(seesaw.goat_grams(), 500.0), "o peso do lado da cabra deve ser 500 g")

	await _cleanup(mountain)


func test_rampa_completa_leva_o_jogador_ate_a_cabra() -> void:
	var mountain = await _spawn_mountain()
	await _close_intro(mountain)
	var player = mountain.player
	var seesaw: Seesaw = mountain.seesaw

	# 2 kg + 1 kg = 3 kg: a combinação que chega à plataforma.
	seesaw.add_stone(_stone_at(mountain, 340.0), -60.0)
	seesaw.add_stone(_stone_at(mountain, 480.0), -100.0)
	# Espera a tábua terminar de girar (a animação dura 0,8 s).
	await get_tree().create_timer(1.2).timeout

	# Cai sobre a rampa, no meio, e sobe andando para a direita.
	player.global_position = Vector2(1150.0, 300.0)
	await _wait_until(func() -> bool: return player.is_on_floor())
	Input.action_press("right")
	var started: int = Time.get_ticks_msec()
	while Time.get_ticks_msec() - started < 4000 and player.global_position.x < MOUNTAIN.PLATEAU_X + 150.0:
		await get_tree().process_frame
	Input.action_release("right")

	check(player.global_position.x > MOUNTAIN.PLATEAU_X,
		"o jogador deve conseguir subir a rampa até a plataforma (x = %d)" % player.global_position.x)
	check(player.global_position.y < MOUNTAIN.PLATEAU_Y,
		"o jogador deve estar acima da altura da plataforma (y = %d)" % player.global_position.y)

	await _cleanup(mountain)


func test_ajudar_a_cabra_libera_a_ficha() -> void:
	var mountain = await _spawn_mountain()
	await _close_intro(mountain)

	mountain.goat.interact()
	check(Journal.get_state("cabra-montesa") == Journal.HELPED, "ajudar a cabra deve marcá-la como ajudada")

	var shown: bool = await _wait_until(func() -> bool: return mountain.curiosity_card.visible)
	check(shown, "a ficha da cabra deve aparecer depois de ajudá-la")
	if shown:
		check(mountain.curiosity_card.name_label.text == "Cabra-montesa", "a ficha deve mostrar a cabra-montesa")
		check(mountain.curiosity_card.replay_button.text == "Jogar de novo", "a ficha deve ter o botão de replay")
		var card: CuriosityCard = mountain.curiosity_card
		check(card.source_label.text.begins_with("Fonte: "), "a ficha deve citar a fonte (obtido: %s)" % card.source_label.text)
		check(card.picture.texture != null, "a ficha da cabra deve ter a foto")
		check(card.scientific_label.text == "Nome científico: Capra pyrenaica",
			"a ficha deve trazer o nome científico (obtido: %s)" % card.scientific_label.text)
		check(card.next_button.visible and card.next_button.text == "Concluir expedição",
			"a ficha da última fase deve levar ao final (obtido: %s)" % card.next_button.text)
		card.replay_button.pressed.emit()
		check(Game.last_requested == Game.MOUNTAIN_SCENE, "'Jogar de novo' deve recarregar a montanha")
		card.next_button.pressed.emit()
		check(Game.last_requested == Game.ENDING_SCENE, "'Concluir expedição' deve levar à tela final (obtido: %s)" % Game.last_requested)

	await _cleanup(mountain)


func test_hud_da_montanha_nao_mostra_progresso_e_tem_pausa() -> void:
	var mountain = await _spawn_mountain()
	await _close_intro(mountain)

	check(not mountain.hud.progress_label.visible, "a montanha não deve mostrar 'Progresso: X / Y'")
	var has_pause: bool = false
	for child: Node in mountain.get_children():
		if child is PauseMenu:
			has_pause = true
	check(has_pause, "a fase deve ter o menu de pausa")
	check(mountain.intro_modal.title_label.text.begins_with("Fase 2 de 2"), "a introdução deve dizer 'Fase 2 de 2'")

	await _cleanup(mountain)


func test_cair_no_abismo_reaparece_na_margem_e_devolve_a_pedra() -> void:
	var mountain = await _spawn_mountain()
	await _close_intro(mountain)
	var player = mountain.player
	var stone: Stone = _stone_at(mountain, 200.0)
	await _wait_until(func() -> bool: return player.is_on_floor())
	player.pick_up(stone)

	player.global_position = Vector2(1100.0, 1600.0)
	await get_tree().process_frame
	await get_tree().process_frame

	check(player.global_position.y < 700.0,
		"o jogador deve reaparecer na margem (y = %d)" % player.global_position.y)
	check(player.carried == null, "cair deve soltar a pedra da mão")
	check(stone.get_parent() == mountain, "a pedra deve voltar ao mundo ao cair")

	await _cleanup(mountain)


func test_cabra_fotografada_da_plataforma() -> void:
	var mountain = await _spawn_mountain()
	await _close_intro(mountain)
	var player = mountain.player
	var goat = mountain.goat

	# Do alto da plataforma, a cabra fica na tela e a foto registra a observação.
	player.global_position = Vector2(1500.0, 300.0)
	await _wait_until(func() -> bool: return player.is_on_floor())
	player.get_node("Camera2D").force_update_scroll()
	player._process(0.0)
	check(goat.photo_hint.visible, "o aviso 'Fotografar' deve aparecer com a cabra na tela")

	player._try_photograph()
	check(Journal.get_state("cabra-montesa") == Journal.OBSERVED,
		"a foto da cabra deve registrar a observação")

	await _cleanup(mountain)
