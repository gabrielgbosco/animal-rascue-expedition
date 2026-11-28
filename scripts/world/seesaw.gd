class_name Seesaw
extends Node2D
## Gangorra da Fase 2 (Montanhas).
##
## Uma tábua presa a um apoio. O braço curto fica na margem do jogador e o braço
## longo sobre o abismo, em direção à plataforma da cabra. A gangorra mede a
## diferença de massa entre os dois lados: a massa do lado da margem (x < 0)
## conta a favor da subida, e a do lado da cabra (x > 0) conta contra. Pedras de
## lados opostos se anulam, então o jogador precisa somar e comparar.
##
## Ângulo em graus: positivo = lado da cabra para cima. Quando a diferença chega
## a [constant RAMP_NET_GRAMS], a tábua vira uma rampa até a plataforma e
## [signal ramp_ready] é emitido. A origem do nó é o apoio (pivô).

## Emitido sempre que a inclinação muda (com o novo ângulo em graus).
signal tilt_changed(angle_deg: float)
## Emitido uma vez, quando a rampa alcança a plataforma.
signal ramp_ready

## Comprimento do braço da margem, em pixels.
const LEFT_ARM: float = 150.0
## Comprimento do braço da cabra, em pixels.
const RIGHT_ARM: float = 470.0
## Espessura da tábua.
const THICKNESS: float = 16.0
## Ângulo de repouso: sem diferença de massa, o lado da cabra fica abaixado.
const REST_DEG: float = -20.0
## Ângulo máximo: a tábua encosta no limite e não gira mais.
const MAX_DEG: float = 45.0
## Quanto a tábua sobe por grama de diferença (0,02 grau por grama, ou 20 graus por quilo).
const DEG_PER_GRAM: float = 0.02
## Diferença de massa (em gramas) que leva a tábua até a plataforma: 3 kg.
const RAMP_NET_GRAMS: float = 3000.0
## A partir deste ângulo, a rampa chega à plataforma (com folga para o arredondamento).
const RAMP_REACH_DEG: float = 39.5

## Ângulo atual em graus (positivo = lado da cabra para cima).
var angle_deg: float = REST_DEG

var _stones: Array[Stone] = []
var _ramp_announced: bool = false
var _tween: Tween = null


## Ângulo de equilíbrio para uma diferença de massa, em gramas.
static func target_angle_deg(net_grams: float) -> float:
	return clampf(REST_DEG + net_grams * DEG_PER_GRAM, REST_DEG, MAX_DEG)


## Diferença de massa entre os lados, em gramas. Cada entrada é Vector2(x, gramas),
## com x em relação ao apoio. Massa do lado da margem (x < 0) conta a favor.
static func net_weight(loads: Array) -> float:
	var net: float = 0.0
	for entry: Vector2 in loads:
		net += entry.y if entry.x < 0.0 else -entry.y
	return net


func _ready() -> void:
	add_to_group("seesaw")
	_build_plank()
	rotation = deg_to_rad(-angle_deg)


func _build_plank() -> void:
	var visual := ColorRect.new()
	visual.position = Vector2(-LEFT_ARM, -THICKNESS / 2.0)
	visual.size = Vector2(LEFT_ARM + RIGHT_ARM, THICKNESS)
	visual.color = Color(0.62, 0.42, 0.22)
	add_child(visual)

	var body := StaticBody2D.new()
	body.position = Vector2((RIGHT_ARM - LEFT_ARM) / 2.0, 0.0)
	var shape := CollisionShape2D.new()
	var rect := RectangleShape2D.new()
	rect.size = Vector2(LEFT_ARM + RIGHT_ARM, THICKNESS)
	shape.shape = rect
	body.add_child(shape)
	add_child(body)


## Massa total sobre o lado da margem, em gramas.
func margin_grams() -> float:
	return _side_grams(true)


## Massa total sobre o lado da cabra, em gramas.
func goat_grams() -> float:
	return _side_grams(false)


func _side_grams(margin_side: bool) -> float:
	var total: float = 0.0
	for stone: Stone in _stones:
		if (stone.position.x < 0.0) == margin_side:
			total += stone.mass_grams
	return total


## True se o x global está sobre a tábua (o jogador pode largar uma pedra aqui).
func covers_global_x(global_x: float) -> bool:
	var local_x: float = to_local(Vector2(global_x, global_position.y)).x
	return local_x >= -LEFT_ARM and local_x <= RIGHT_ARM


## Coloca uma pedra sobre a tábua, na posição x local indicada.
func add_stone(stone: Stone, local_x: float) -> void:
	stone.reparent(self, true)
	var x: float = clampf(local_x, -LEFT_ARM + stone.size.x / 2.0, RIGHT_ARM - stone.size.x / 2.0)
	stone.position = Vector2(x, -THICKNESS / 2.0 - stone.size.y / 2.0)
	stone.rotation = 0.0
	_stones.append(stone)
	_refresh_tilt()


## Tira uma pedra da tábua (o jogador a pegou de volta).
func remove_stone(stone: Stone) -> void:
	_stones.erase(stone)
	_refresh_tilt()


func stone_count() -> int:
	return _stones.size()


func _refresh_tilt() -> void:
	var loads: Array = []
	for stone: Stone in _stones:
		loads.append(Vector2(stone.position.x, stone.mass_grams))
	set_tilt(target_angle_deg(net_weight(loads)))


## Gira a tábua até [param target] (em graus) com uma animação suave.
func set_tilt(target: float) -> void:
	if is_equal_approx(target, angle_deg):
		return
	if _tween:
		_tween.kill()
	angle_deg = target
	_tween = create_tween()
	_tween.tween_property(self, "rotation", deg_to_rad(-target), 0.8).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	tilt_changed.emit(target)
	if target >= RAMP_REACH_DEG and not _ramp_announced:
		_ramp_announced = true
		ramp_ready.emit()
