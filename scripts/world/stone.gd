class_name Stone
extends Area2D
## Pedra que o explorador carrega até a gangorra.
##
## Cada pedra tem uma massa em gramas, escrita nela (ex.: "500 g", "2 kg"). Pedras
## mais pesadas são maiores e mais escuras. O jogador precisa somar os pesos para
## decidir quais pedras usar na gangorra.

## Forma de carregar a pedra: sobre a cabeça do jogador.
const CARRY_OFFSET: Vector2 = Vector2(0, -230)
## Menor e maior massa usadas para escalar o tamanho visual.
const MIN_GRAMS: float = 500.0
const MAX_GRAMS: float = 2000.0

## Massa da pedra, em gramas (unidade-base do [Units] para massa).
@export var mass_grams: float = 500.0

## Tamanho visual e de colisão, definido pela massa.
var size: Vector2 = Vector2(60, 44)
## Onde a pedra volta se o explorador cair com ela (posição global, no chão).
var home_position: Vector2 = Vector2.ZERO
## Mundo onde a pedra volta se o explorador cair com ela.
var home_parent: Node = null

var _label: Label


## Tamanho de uma pedra com essa massa: pedras mais pesadas são maiores.
static func size_for(grams: float) -> Vector2:
	var t: float = clampf((grams - MIN_GRAMS) / (MAX_GRAMS - MIN_GRAMS), 0.0, 1.0)
	return Vector2(60, 44).lerp(Vector2(112, 80), t)


## Cor de uma pedra com essa massa: pedras mais pesadas são mais escuras.
static func color_for(grams: float) -> Color:
	var t: float = clampf((grams - MIN_GRAMS) / (MAX_GRAMS - MIN_GRAMS), 0.0, 1.0)
	return Color(0.8, 0.75, 0.66).lerp(Color(0.42, 0.4, 0.38), t)


## Texto da massa, no padrão do jogo (ex.: "500 g", "2 kg").
static func label_for(grams: float) -> String:
	return Units.format(grams, Units.QuantityType.MASS)


func _ready() -> void:
	size = size_for(mass_grams)
	# Mesma camada do jogador e da cabra: é isso que faz o aviso de interação aparecer.
	collision_layer = 4
	collision_mask = 0
	monitoring = false
	monitorable = true
	add_to_group("stones")

	var shape := CollisionShape2D.new()
	var rect := RectangleShape2D.new()
	rect.size = size + Vector2(24, 24)
	shape.shape = rect
	add_child(shape)

	_label = Label.new()
	_label.text = label_for(mass_grams)
	_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_label.position = Vector2(-80, -size.y / 2.0 - 40.0)
	_label.size = Vector2(160, 30)
	_label.add_theme_font_size_override("font_size", 22)
	_label.add_theme_color_override("font_color", Color.WHITE)
	_label.add_theme_color_override("font_outline_color", Color(0.1, 0.1, 0.1))
	_label.add_theme_constant_override("outline_size", 6)
	add_child(_label)
	queue_redraw()


func _draw() -> void:
	var points: PackedVector2Array = PackedVector2Array()
	var steps: int = 14
	for i: int in steps:
		var t: float = TAU * float(i) / float(steps)
		# Leve irregularidade para a pedra não parecer um oval perfeito.
		var wobble: float = 1.0 + 0.06 * sin(t * 3.0)
		points.append(Vector2(cos(t) * size.x / 2.0 * wobble, sin(t) * size.y / 2.0 * wobble))
	draw_colored_polygon(points, color_for(mass_grams))
	points.append(points[0])
	draw_polyline(points, Color(0.2, 0.18, 0.16), 3.0)


## Chamado pelo jogador (via área de interação) ao apertar E perto da pedra.
func interact() -> void:
	var player: Player = get_tree().get_first_node_in_group("player") as Player
	if player:
		player.pick_up(self)


## Passa a seguir o jogador, sobre a cabeça. Sai da gangorra, se estiver nela.
func set_carried(carrier: Node2D) -> void:
	var seesaw: Seesaw = get_parent() as Seesaw
	if seesaw:
		seesaw.remove_stone(self)
	monitorable = false
	reparent(carrier, true)
	position = CARRY_OFFSET
	rotation = 0.0


## Solta a pedra no mundo, na posição global indicada (no chão).
func put_on_ground(world: Node, ground_point: Vector2) -> void:
	reparent(world, true)
	global_position = ground_point
	rotation = 0.0
	monitorable = true


## Volta à posição inicial (usado quando o explorador cai do mapa com a pedra).
func return_home() -> void:
	if home_parent:
		put_on_ground(home_parent, home_position)
