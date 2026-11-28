class_name Goat
extends Wildlife
## Cabra-montesa presa na plataforma alta da Fase 2.
##
## Ajudá-la é chegar até ela e apertar E. A origem do nó fica nos pés da cabra.

## Emitido quando o jogador ajuda a cabra.
signal helped

const TEXTURE_PATH: String = "res://assets/generated/goat_base.png"
## Altura da cabra no mundo, em pixels.
const HEIGHT: float = 260.0

var sprite: Sprite2D

var _helped: bool = false


func _init() -> void:
	species_id = "cabra-montesa"
	hint_top = -300.0


func _ready() -> void:
	super._ready()
	# Mesma camada das pedras e do ponto de interação do jogador.
	collision_layer = 4
	collision_mask = 0
	monitoring = false
	monitorable = true

	var shape := CollisionShape2D.new()
	var circle := CircleShape2D.new()
	circle.radius = 130.0
	shape.shape = circle
	shape.position = Vector2(0, -90)
	add_child(shape)

	# A imagem olha para a esquerda, para o lado de onde o jogador chega pela rampa.
	var texture: Texture2D = load(TEXTURE_PATH)
	sprite = Sprite2D.new()
	sprite.texture = texture
	sprite.centered = false
	sprite.offset = Vector2(-texture.get_width() / 2.0, -texture.get_height())
	var factor: float = HEIGHT / float(texture.get_height())
	sprite.scale = Vector2(factor, factor)
	add_child(sprite)


## Chamado pelo jogador (via área de interação) ao apertar E perto da cabra.
func interact() -> void:
	if _helped:
		return
	_helped = true
	helped.emit()


## Depois de ajudada, a cabra se vira e segue para a direita até sumir.
func walk_away() -> void:
	sprite.flip_h = true
	var tween: Tween = create_tween()
	tween.tween_property(self, "position:x", position.x + 260.0, 1.2).set_trans(Tween.TRANS_SINE)
	tween.parallel().tween_property(self, "modulate:a", 0.0, 1.2)
