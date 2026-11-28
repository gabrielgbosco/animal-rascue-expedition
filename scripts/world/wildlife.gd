class_name Wildlife
extends Area2D
## Base para animais do mundo que podem ser fotografados pelo explorador.
##
## Entra no grupo "wildlife" (o jogador procura ali o que fotografar) e mostra o
## aviso "Fotografar (F)" enquanto o animal está na tela e ainda não foi visto.
## A área (Area2D) existe para o jogador conseguir "interagir" com o animal
## quando a subclasse tiver forma de colisão; sem forma, o animal só é fotografado.

## Espécie no catálogo (chave em [SpeciesDB]).
@export var species_id: String = ""

## Altura do aviso "Fotografar (F)" em relação à origem do animal (em pixels locais).
@export var hint_top: float = -210.0

## Aviso mostrado sobre o animal enquanto ele está na tela.
var photo_hint: Label


func _ready() -> void:
	add_to_group("wildlife")
	_build_photo_hint()


## Registra a observação no diário. Retorna true só na primeira foto.
func photograph() -> bool:
	return Journal.observe(species_id)


## O jogador chama isso a cada quadro: [param in_view] é true se o animal está na tela.
func set_photo_hint(in_view: bool) -> void:
	photo_hint.visible = in_view and Journal.get_state(species_id) == Journal.UNKNOWN


func _build_photo_hint() -> void:
	photo_hint = Label.new()
	photo_hint.text = "Fotografar (%s)" % ExplorerToolbar.key_text("photo")
	photo_hint.visible = false
	photo_hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	photo_hint.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	photo_hint.offset_left = -170.0
	photo_hint.offset_right = 170.0
	photo_hint.offset_top = hint_top
	photo_hint.offset_bottom = hint_top + 50.0
	photo_hint.add_theme_font_size_override("font_size", 30)
	photo_hint.add_theme_color_override("font_color", Color.WHITE)
	photo_hint.add_theme_color_override("font_outline_color", Color(0.1, 0.1, 0.1))
	photo_hint.add_theme_constant_override("outline_size", 8)
	# Acima do cenário (o animal pode ficar atrás das margens, com z_index negativo).
	photo_hint.z_index = 30
	add_child(photo_hint)
