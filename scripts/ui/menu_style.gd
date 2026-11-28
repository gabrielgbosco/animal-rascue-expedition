class_name MenuStyle
extends RefCounted
## Estilo e peças comuns das telas de menu (início, pausa e final): botões,
## rótulos com contorno, painéis e a lista de controles do jogo.

const INK: Color = Color(0.23, 0.15, 0.09)
const CREAM: Color = Color(0.97, 0.93, 0.83)
const GOLD: Color = Color(1.0, 0.85, 0.3)
const GREEN: Color = Color(0.26, 0.58, 0.24)
const GREEN_DARK: Color = Color(0.16, 0.4, 0.15)
const WOOD: Color = Color(0.55, 0.36, 0.18)
const WOOD_DARK: Color = Color(0.36, 0.22, 0.1)

## Teclas do jogo: [tecla, o que faz]. Lidas aqui para o menu e a pausa mostrarem a mesma lista.
const CONTROLS: Array = [
	["A  D", "andar (ou as setas)"],
	["Espaço", "pular (ou W)"],
	["E", "pegar, largar e interagir"],
	["F", "fotografar um animal na tela"],
	["J", "abrir o diário do explorador"],
	["Esc", "pausar o jogo"],
]


## Botão grande do menu. [param primary] deixa o botão verde, para a ação principal.
static func make_button(text: String, primary: bool = false) -> Button:
	var button := Button.new()
	button.text = text
	button.custom_minimum_size = Vector2(0, 64)
	apply_button_style(button, primary, 28)
	return button


## Aplica o visual dos botões do menu a um botão que já existe (como os da ficha do animal).
static func apply_button_style(button: Button, primary: bool = false, font_size: int = 28) -> void:
	button.add_theme_font_size_override("font_size", font_size)
	var base: Color = GREEN if primary else WOOD
	var dark: Color = GREEN_DARK if primary else WOOD_DARK
	button.add_theme_color_override("font_color", CREAM)
	button.add_theme_color_override("font_hover_color", Color.WHITE)
	button.add_theme_color_override("font_pressed_color", Color.WHITE)
	button.add_theme_color_override("font_focus_color", Color.WHITE)
	button.add_theme_stylebox_override("normal", _button_style(base, dark))
	button.add_theme_stylebox_override("hover", _button_style(base.lightened(0.15), dark))
	button.add_theme_stylebox_override("pressed", _button_style(base.darkened(0.12), dark, 2))
	button.add_theme_stylebox_override("focus", _button_style(base.lightened(0.15), GOLD))


static func _button_style(fill: Color, border: Color, bottom: int = 6) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = fill
	style.border_color = border
	style.set_border_width_all(3)
	style.border_width_bottom = bottom
	style.set_corner_radius_all(14)
	style.content_margin_left = 24.0
	style.content_margin_right = 24.0
	return style


## Rótulo com contorno escuro, legível sobre o céu e sobre a montanha.
static func make_label(text: String, font_size: int, color: Color = CREAM, outline: int = 8) -> Label:
	var label := Label.new()
	label.text = text
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", color)
	label.add_theme_color_override("font_outline_color", INK)
	label.add_theme_constant_override("outline_size", outline)
	return label


## Painel de papel, para os textos longos (como jogar, pausa).
static func panel_style() -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = Color(0.99, 0.96, 0.88)
	style.border_color = WOOD_DARK
	style.set_border_width_all(5)
	style.set_corner_radius_all(22)
	style.shadow_color = Color(0, 0, 0, 0.5)
	style.shadow_size = 20
	style.shadow_offset = Vector2(0, 8)
	style.set_content_margin_all(36)
	return style


## Tecla desenhada como um keycap (mesmo visual da barra de atalhos do jogo).
static func make_keycap(text: String, font_size: int = 24) -> Control:
	var style := StyleBoxFlat.new()
	style.bg_color = CREAM
	style.border_color = INK
	style.set_border_width_all(2)
	style.border_width_bottom = 5
	style.set_corner_radius_all(8)
	style.content_margin_left = 14.0
	style.content_margin_right = 14.0
	style.content_margin_top = 3.0
	style.content_margin_bottom = 3.0
	var keycap := PanelContainer.new()
	keycap.add_theme_stylebox_override("panel", style)
	var label := Label.new()
	label.text = text
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", INK)
	keycap.add_child(label)
	return keycap


## Lista de controles: uma linha por tecla, com o keycap e a explicação.
static func make_controls_list() -> Control:
	var box := VBoxContainer.new()
	box.add_theme_constant_override("separation", 10)
	for entry: Array in CONTROLS:
		var row := HBoxContainer.new()
		row.add_theme_constant_override("separation", 18)
		var key_slot := Control.new()
		key_slot.custom_minimum_size = Vector2(150, 46)
		var key: Control = make_keycap(str(entry[0]))
		key_slot.add_child(key)
		row.add_child(key_slot)
		var description := Label.new()
		description.text = str(entry[1])
		description.add_theme_font_size_override("font_size", 24)
		description.add_theme_color_override("font_color", INK)
		description.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		row.add_child(description)
		box.add_child(row)
	return box
