extends Node
## Testes do fluxo entre telas: tela de início, menu de pausa, tela final e a
## ordem das fases (Game). Nenhum teste troca de cena de verdade.

const START_SCENE: PackedScene = preload("res://scenes/start.tscn")
const ENDING_SCENE: PackedScene = preload("res://scenes/ending.tscn")

var failures: Array[String] = []


func check(condition: bool, message: String) -> void:
	if not condition:
		failures.append(message)


func _fresh() -> void:
	Journal.persist = false
	Journal.reset()
	get_tree().paused = false
	Game.transitions_enabled = false
	Game.last_requested = ""


func _key(keycode: Key) -> InputEventKey:
	var event := InputEventKey.new()
	event.keycode = keycode
	event.physical_keycode = keycode
	event.pressed = true
	return event


func _spawn(scene: PackedScene) -> Node:
	var node: Node = scene.instantiate()
	get_tree().root.add_child(node)
	await get_tree().process_frame
	return node


func _despawn(node: Node) -> void:
	get_tree().paused = false
	node.queue_free()
	await get_tree().process_frame


# --- Ordem das fases ---------------------------------------------------------

func test_ordem_das_fases() -> void:
	check(Game.phase_number(Game.FOREST_SCENE) == 1, "a floresta é a fase 1")
	check(Game.phase_number(Game.MOUNTAIN_SCENE) == 2, "a montanha é a fase 2")
	check(Game.phase_number(Game.START_SCENE) == 0, "o início não é uma fase")
	check(Game.next_scene_after(Game.FOREST_SCENE) == Game.MOUNTAIN_SCENE, "depois da floresta vem a montanha")
	check(Game.next_scene_after(Game.MOUNTAIN_SCENE) == Game.ENDING_SCENE, "depois da montanha vem o final")
	check(Game.next_label_after(Game.FOREST_SCENE) == "Próxima fase", "botão da fase 1")
	check(Game.next_label_after(Game.MOUNTAIN_SCENE) == "Concluir expedição", "botão da última fase")
	for path: String in [Game.START_SCENE, Game.FOREST_SCENE, Game.MOUNTAIN_SCENE, Game.ENDING_SCENE]:
		check(ResourceLoader.exists(path), "a cena %s deve existir" % path)


func test_cena_principal_e_a_tela_de_inicio() -> void:
	check(str(ProjectSettings.get_setting("application/run/main_scene")) == Game.START_SCENE,
		"o jogo deve abrir na tela de início")


# --- Tela de início ----------------------------------------------------------

func test_jogar_comeca_expedicao_nova_na_floresta() -> void:
	_fresh()
	Journal.help("tartaruga") # sobra de uma expedição anterior
	var start: StartScreen = await _spawn(START_SCENE)

	check(start.play_button.text == "Jogar", "o botão principal deve se chamar 'Jogar'")
	check(start.play_button.has_focus(), "o foco deve começar em 'Jogar' (Enter inicia)")
	start.play_button.pressed.emit()
	check(Game.last_requested == Game.FOREST_SCENE, "Jogar deve ir para a floresta (obtido: %s)" % Game.last_requested)
	check(Journal.get_state("tartaruga") == Journal.UNKNOWN, "Jogar deve começar com o diário em branco")

	await _despawn(start)


func test_como_jogar_abre_e_fecha() -> void:
	_fresh()
	var start: StartScreen = await _spawn(START_SCENE)
	check(not start.howto_overlay.visible, "'Como jogar' começa fechado")

	start.howto_button.pressed.emit()
	check(start.howto_overlay.visible, "o botão deve abrir 'Como jogar'")
	start._unhandled_input(_key(KEY_ESCAPE))
	check(not start.howto_overlay.visible, "Esc deve fechar 'Como jogar'")

	await _despawn(start)


func test_diario_abre_na_tela_de_inicio() -> void:
	_fresh()
	var start: StartScreen = await _spawn(START_SCENE)

	start.journal_button.pressed.emit()
	check(start.journal_screen.visible, "o botão deve abrir o diário")
	start.journal_screen.close()
	check(not get_tree().paused, "fechar o diário deve retomar a árvore")

	await _despawn(start)


# --- Menu de pausa -----------------------------------------------------------

func test_esc_pausa_e_continua() -> void:
	_fresh()
	var pause := PauseMenu.new()
	add_child(pause)
	await get_tree().process_frame
	check(not pause.visible, "a pausa começa fechada")

	pause._unhandled_input(_key(KEY_ESCAPE))
	check(pause.visible and get_tree().paused, "Esc deve abrir a pausa e pausar o jogo")
	check(pause.resume_button.has_focus(), "o foco deve começar em 'Continuar'")
	pause._unhandled_input(_key(KEY_ESCAPE))
	check(not pause.visible and not get_tree().paused, "Esc de novo deve continuar o jogo")

	pause.open()
	pause.resume_button.pressed.emit()
	check(not pause.visible and not get_tree().paused, "'Continuar' deve retomar o jogo")

	pause.queue_free()
	get_tree().paused = false


func test_esc_nao_abre_a_pausa_sobre_outro_modal() -> void:
	_fresh()
	var pause := PauseMenu.new()
	add_child(pause)
	await get_tree().process_frame

	get_tree().paused = true # como a introdução, a ficha ou o diário
	pause._unhandled_input(_key(KEY_ESCAPE))
	check(not pause.visible, "Esc não deve abrir a pausa sobre outro modal")
	check(get_tree().paused, "o modal que já pausava deve continuar valendo")

	get_tree().paused = false
	pause.queue_free()


func test_pausa_recomeca_a_fase_e_volta_ao_menu() -> void:
	_fresh()
	var pause := PauseMenu.new()
	pause.restart_path = Game.MOUNTAIN_SCENE
	add_child(pause)
	await get_tree().process_frame

	pause.open()
	pause.restart_button.pressed.emit()
	check(Game.last_requested == Game.MOUNTAIN_SCENE, "'Recomeçar a fase' deve recarregar a fase (obtido: %s)" % Game.last_requested)

	pause.open()
	pause.menu_button.pressed.emit()
	check(Game.last_requested == Game.START_SCENE, "'Menu inicial' deve voltar ao início (obtido: %s)" % Game.last_requested)

	pause.queue_free()
	get_tree().paused = false


# --- Tela final --------------------------------------------------------------

func test_tela_final_mostra_os_animais_ajudados() -> void:
	_fresh()
	Journal.help("tartaruga")
	Journal.help("cabra-montesa")
	var ending: EndingScreen = await _spawn(ENDING_SCENE)

	check(ending.species_labels.size() == 2, "a tela final deve ter uma ficha por animal")
	for label: Label in ending.species_labels:
		check(label.text == "Ajudada", "os dois animais devem aparecer como ajudados (obtido: %s)" % label.text)

	await _despawn(ending)


func test_tela_final_oferece_jogar_de_novo_menu_e_diario() -> void:
	_fresh()
	var ending: EndingScreen = await _spawn(ENDING_SCENE)

	check(ending.replay_button.has_focus(), "o foco deve começar em 'Jogar de novo'")
	ending.menu_button.pressed.emit()
	check(Game.last_requested == Game.START_SCENE, "'Menu inicial' deve voltar ao início")

	Journal.help("cabra-montesa")
	ending.replay_button.pressed.emit()
	check(Game.last_requested == Game.FOREST_SCENE, "'Jogar de novo' deve voltar à floresta")
	check(Journal.get_state("cabra-montesa") == Journal.UNKNOWN, "'Jogar de novo' deve zerar o diário")

	ending.journal_button.pressed.emit()
	check(ending.journal_screen.visible, "o botão deve abrir o diário")
	ending.journal_screen.close()

	await _despawn(ending)
