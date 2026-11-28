extends Node
## Game (autoload): o fluxo entre as telas do jogo.
##
## Início -> Fase 1 (floresta) -> Fase 2 (montanha) -> Final. Concentra os caminhos
## das cenas, a ordem das fases e a transição com fade, para as telas e as fases
## só pedirem "vá para a próxima" sem saber o que vem depois.

const START_SCENE: String = "res://scenes/start.tscn"
const FOREST_SCENE: String = "res://scenes/forest.tscn"
const MOUNTAIN_SCENE: String = "res://scenes/mountain_01.tscn"
const ENDING_SCENE: String = "res://scenes/ending.tscn"

## Ordem das fases jogáveis.
const PHASES: Array[String] = [FOREST_SCENE, MOUNTAIN_SCENE]

## Duração (em segundos) de cada metade do fade entre telas.
const FADE_TIME: float = 0.3

## Emitido a cada pedido de troca de tela (com o caminho da cena).
signal scene_requested(path: String)

## Testes desligam a troca real de cena; o pedido continua registrado em [member last_requested].
var transitions_enabled: bool = true
var last_requested: String = ""

var _fade: ColorRect
var _busy: bool = false


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	var layer := CanvasLayer.new()
	layer.layer = 100
	add_child(layer)
	_fade = ColorRect.new()
	_fade.set_anchors_preset(Control.PRESET_FULL_RECT)
	_fade.color = Color(0.05, 0.08, 0.12, 0.0)
	_fade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	layer.add_child(_fade)


## Número da fase (a partir de 1) ou 0 se o caminho não for de uma fase.
static func phase_number(path: String) -> int:
	return PHASES.find(path) + 1


## Cena que vem depois de [param path]: a próxima fase ou, na última, o final.
static func next_scene_after(path: String) -> String:
	var index: int = PHASES.find(path)
	if index >= 0 and index + 1 < PHASES.size():
		return PHASES[index + 1]
	return ENDING_SCENE


## Texto do botão que avança depois de [param path] ("Próxima fase" ou "Concluir expedição").
static func next_label_after(path: String) -> String:
	return "Concluir expedição" if next_scene_after(path) == ENDING_SCENE else "Próxima fase"


## Começa uma expedição nova: diário em branco e a primeira fase.
func start_new_game() -> void:
	Journal.reset()
	go_to(PHASES[0])


## Vai para outra cena, com fade. Sai de qualquer pausa antes de trocar.
func go_to(path: String) -> void:
	last_requested = path
	scene_requested.emit(path)
	if not transitions_enabled or _busy:
		return
	_busy = true
	_fade.mouse_filter = Control.MOUSE_FILTER_STOP
	var out: Tween = create_tween()
	out.tween_property(_fade, "color:a", 1.0, FADE_TIME)
	await out.finished
	get_tree().paused = false
	get_tree().change_scene_to_file(path)
	await get_tree().process_frame
	await get_tree().process_frame
	var back: Tween = create_tween()
	back.tween_property(_fade, "color:a", 0.0, FADE_TIME)
	await back.finished
	_fade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_busy = false


func quit_game() -> void:
	get_tree().quit()
