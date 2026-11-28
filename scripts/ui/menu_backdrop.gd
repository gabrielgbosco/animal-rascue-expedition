class_name MenuBackdrop
extends Control
## Cenário das telas de menu (início e final): céu, nuvens, montanhas, chão com
## grama e os personagens do jogo (explorador, tartaruga e cabra-montesa).
##
## Montado em código, nas coordenadas do jogo (1920 x 1080), com as mesmas
## imagens das fases.

const WORLD: Vector2 = Vector2(1920, 1080)
## Altura em que fica o chão (a grama).
const GROUND_Y: float = 820.0

const PLAYER_TEXTURE: String = "res://assets/player/png_without_a_shadow/summer/idle/1_summer_Idle_000.png"
const TURTLE_TEXTURE: String = "res://assets/generated/turtle_base.png"
const GOAT_TEXTURE: String = "res://assets/generated/goat_base.png"
const GROUND_TEXTURE: String = "res://assets/generated/ground_band2.png"
const TUFT_TEXTURE: String = "res://assets/generated/grass_tuft.png"

## Personagens: [textura, x do centro, altura em pixels, vira para a direita?]
const CHARACTERS: Array = [
	[PLAYER_TEXTURE, 300.0, 330.0, true],
	[TURTLE_TEXTURE, 1380.0, 150.0, false],
	[GOAT_TEXTURE, 1640.0, 280.0, false],
]


## Mostra o explorador, a tartaruga e a cabra no chão (a tela final usa fichas no lugar).
var show_characters: bool = true


func _ready() -> void:
	set_anchors_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	_build_ground()
	_build_tufts()
	if show_characters:
		for entry: Array in CHARACTERS:
			_add_character(str(entry[0]), float(entry[1]), float(entry[2]), bool(entry[3]))


func _draw() -> void:
	# Céu em degradê (mais claro perto do horizonte).
	var top: Color = Color(0.36, 0.7, 1.0)
	var bottom: Color = Color(0.8, 0.93, 1.0)
	draw_polygon(
		PackedVector2Array([Vector2(0, 0), Vector2(WORLD.x, 0), Vector2(WORLD.x, GROUND_Y), Vector2(0, GROUND_Y)]),
		PackedColorArray([top, top, bottom, bottom]))

	# Montanhas ao fundo.
	var peaks: Array = [
		[Vector2(-200, GROUND_Y), Vector2(260, 360), Vector2(720, GROUND_Y)],
		[Vector2(500, GROUND_Y), Vector2(1020, 250), Vector2(1540, GROUND_Y)],
		[Vector2(1250, GROUND_Y), Vector2(1700, 420), Vector2(2200, GROUND_Y)],
	]
	for peak: Array in peaks:
		draw_colored_polygon(PackedVector2Array(peak), Color(0.5, 0.62, 0.8))
	# Neve no topo da montanha do meio.
	draw_colored_polygon(PackedVector2Array([Vector2(930, 330), Vector2(1020, 250), Vector2(1110, 330), Vector2(1060, 310), Vector2(1020, 345), Vector2(980, 310)]), Color(0.95, 0.97, 1.0))

	# Nuvens: círculos sobrepostos.
	var clouds: Array = [Vector2(300, 170), Vector2(1250, 120), Vector2(1700, 260), Vector2(760, 430)]
	for center: Vector2 in clouds:
		for part: Array in [[-60.0, 10.0, 46.0], [-10.0, -12.0, 58.0], [50.0, 6.0, 48.0], [100.0, 14.0, 34.0]]:
			draw_circle(center + Vector2(float(part[0]), float(part[1])), float(part[2]), Color(1, 1, 1, 0.92))


func _build_ground() -> void:
	var ground := TextureRect.new()
	ground.texture = load(GROUND_TEXTURE)
	ground.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	ground.stretch_mode = TextureRect.STRETCH_SCALE
	ground.position = Vector2(0, GROUND_Y - 8.0)
	ground.size = Vector2(WORLD.x, WORLD.y - GROUND_Y + 8.0)
	ground.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(ground)


func _build_tufts() -> void:
	var tuft: Texture2D = load(TUFT_TEXTURE)
	for tuft_x: float in [90.0, 560.0, 1010.0, 1850.0]:
		var sprite := Sprite2D.new()
		sprite.texture = tuft
		sprite.scale = Vector2(0.6, 0.6)
		sprite.position = Vector2(tuft_x, GROUND_Y - 6.0)
		add_child(sprite)


## Sprite com os pés em [param center_x] (na altura do chão) e a altura pedida.
func _add_character(path: String, center_x: float, height: float, face_right: bool) -> Sprite2D:
	var sprite := Sprite2D.new()
	var texture: Texture2D = load(path)
	sprite.texture = texture
	sprite.centered = false
	var factor: float = height / float(texture.get_height())
	sprite.scale = Vector2(factor, factor)
	sprite.offset = Vector2(-texture.get_width() / 2.0, -texture.get_height())
	sprite.position = Vector2(center_x, GROUND_Y + 14.0)
	# Todas as imagens originais olham para a esquerda.
	sprite.flip_h = face_right
	add_child(sprite)
	# Respiração leve, para a tela não ficar parada.
	var tween: Tween = create_tween().set_loops()
	tween.tween_property(sprite, "position:y", sprite.position.y - 6.0, 1.1).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	tween.tween_property(sprite, "position:y", sprite.position.y, 1.1).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	return sprite
