class_name StartScreen
extends Control
## Tela de início: título do jogo, botão de jogar, como jogar, diário e sair.
##
## É a cena principal do projeto. "Jogar" começa uma expedição nova (diário em
## branco) na primeira fase; o diário aqui mostra o que foi registrado na última.

const TITLE: String = "Animal Rescue Expedition"
const SUBTITLE: String = "Ajude os animais e descubra como eles vivem"

const HOW_TO_PLAY: String = "Você é um explorador que ajuda animais em apuros e aprende sobre eles pelo caminho.\n\nFase 1 — A Ponte da Tartaruga: some o comprimento dos troncos, em metros, para construir uma ponte do tamanho certo.\n\nFase 2 — A Gangorra da Cabra: some o peso das pedras, em gramas e quilos, para a rampa chegar até a cabra-montesa.\n\nFotografe os animais com a câmera e leia a ficha de cada um no diário."

var play_button: Button
var howto_button: Button
var journal_button: Button
var quit_button: Button
var howto_overlay: Control
var journal_screen: JournalScreen

var _howto_close_button: Button


func _ready() -> void:
	get_tree().paused = false
	set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(MenuBackdrop.new())
	_build_menu()
	_build_howto()

	journal_screen = JournalScreen.new()
	add_child(journal_screen)
	journal_screen.toggled.connect(_on_journal_toggled)

	play_button.grab_focus()


func _unhandled_input(event: InputEvent) -> void:
	if howto_overlay.visible and event.is_action_pressed("ui_cancel"):
		close_howto()
		get_viewport().set_input_as_handled()


func _build_menu() -> void:
	var column := VBoxContainer.new()
	column.set_anchors_preset(Control.PRESET_FULL_RECT)
	column.offset_top = 70.0
	column.add_theme_constant_override("separation", 8)
	add_child(column)

	var title: Label = MenuStyle.make_label(TITLE, 104, MenuStyle.GOLD, 18)
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	column.add_child(title)

	var subtitle: Label = MenuStyle.make_label(SUBTITLE, 36, MenuStyle.CREAM, 10)
	subtitle.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	column.add_child(subtitle)

	var gap := Control.new()
	gap.custom_minimum_size = Vector2(0, 36)
	column.add_child(gap)

	var center := CenterContainer.new()
	column.add_child(center)
	var buttons := VBoxContainer.new()
	buttons.custom_minimum_size = Vector2(460, 0)
	buttons.add_theme_constant_override("separation", 16)
	center.add_child(buttons)

	play_button = MenuStyle.make_button("Jogar", true)
	howto_button = MenuStyle.make_button("Como jogar")
	journal_button = MenuStyle.make_button("Diário do explorador")
	quit_button = MenuStyle.make_button("Sair")
	for button: Button in [play_button, howto_button, journal_button, quit_button]:
		buttons.add_child(button)

	play_button.pressed.connect(_on_play_pressed)
	howto_button.pressed.connect(open_howto)
	journal_button.pressed.connect(_on_journal_pressed)
	quit_button.pressed.connect(Game.quit_game)


func _build_howto() -> void:
	howto_overlay = Control.new()
	howto_overlay.set_anchors_preset(Control.PRESET_FULL_RECT)
	howto_overlay.visible = false
	add_child(howto_overlay)

	var dim := ColorRect.new()
	dim.set_anchors_preset(Control.PRESET_FULL_RECT)
	dim.color = Color(0, 0, 0, 0.55)
	howto_overlay.add_child(dim)

	var center := CenterContainer.new()
	center.set_anchors_preset(Control.PRESET_FULL_RECT)
	howto_overlay.add_child(center)

	var panel := PanelContainer.new()
	panel.add_theme_stylebox_override("panel", MenuStyle.panel_style())
	center.add_child(panel)

	var box := VBoxContainer.new()
	box.custom_minimum_size = Vector2(900, 0)
	box.add_theme_constant_override("separation", 18)
	panel.add_child(box)

	var heading := Label.new()
	heading.text = "Como jogar"
	heading.add_theme_font_size_override("font_size", 44)
	heading.add_theme_color_override("font_color", MenuStyle.INK)
	box.add_child(heading)

	var body := Label.new()
	body.text = HOW_TO_PLAY
	body.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	body.add_theme_font_size_override("font_size", 23)
	body.add_theme_color_override("font_color", MenuStyle.INK)
	box.add_child(body)

	box.add_child(MenuStyle.make_controls_list())

	_howto_close_button = MenuStyle.make_button("Entendi", true)
	_howto_close_button.pressed.connect(close_howto)
	box.add_child(_howto_close_button)


func open_howto() -> void:
	howto_overlay.visible = true
	_howto_close_button.grab_focus()


func close_howto() -> void:
	howto_overlay.visible = false
	howto_button.grab_focus()


func _on_play_pressed() -> void:
	Game.start_new_game()


func _on_journal_pressed() -> void:
	journal_screen.open()


func _on_journal_toggled(is_open: bool) -> void:
	if not is_open:
		journal_button.grab_focus()
