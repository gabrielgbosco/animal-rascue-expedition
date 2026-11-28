class_name EndingScreen
extends Control
## Tela final: fecha a expedição mostrando os animais ajudados e o que se aprendeu.
##
## Aparece depois da última fase. Oferece jogar de novo, ver o diário, voltar ao
## menu inicial e sair.

const TITLE: String = "Expedição concluída!"
const SUBTITLE: String = "Você ajudou os animais e aprendeu com eles."
const RECAP: String = "Na ponte, você somou comprimentos em metros. Na gangorra, somou pesos em gramas e quilos."

var replay_button: Button
var journal_button: Button
var menu_button: Button
var quit_button: Button
var journal_screen: JournalScreen
## Uma linha de texto por animal: "Nome — situação". Usado pelos testes.
var species_labels: Array[Label] = []


func _ready() -> void:
	get_tree().paused = false
	set_anchors_preset(Control.PRESET_FULL_RECT)
	var backdrop := MenuBackdrop.new()
	backdrop.show_characters = false
	add_child(backdrop)
	_build()

	journal_screen = JournalScreen.new()
	add_child(journal_screen)
	journal_screen.toggled.connect(_on_journal_toggled)

	replay_button.grab_focus()


func _build() -> void:
	var column := VBoxContainer.new()
	column.set_anchors_preset(Control.PRESET_FULL_RECT)
	column.offset_top = 40.0
	column.add_theme_constant_override("separation", 18)
	add_child(column)

	var title: Label = MenuStyle.make_label(TITLE, 88, MenuStyle.GOLD, 16)
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	column.add_child(title)

	var subtitle: Label = MenuStyle.make_label(SUBTITLE, 36, MenuStyle.CREAM, 10)
	subtitle.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	column.add_child(subtitle)

	var cards_center := CenterContainer.new()
	column.add_child(cards_center)
	var cards := HBoxContainer.new()
	cards.add_theme_constant_override("separation", 40)
	cards_center.add_child(cards)
	for species_id: String in SpeciesDB.ids():
		cards.add_child(_make_species_card(species_id))

	var recap: Label = MenuStyle.make_label(RECAP, 26, MenuStyle.CREAM, 8)
	recap.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	recap.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	recap.custom_minimum_size = Vector2(1560, 0)
	var recap_center := CenterContainer.new()
	recap_center.add_child(recap)
	column.add_child(recap_center)

	var buttons_center := CenterContainer.new()
	column.add_child(buttons_center)
	var buttons := HBoxContainer.new()
	buttons.add_theme_constant_override("separation", 20)
	buttons_center.add_child(buttons)

	replay_button = MenuStyle.make_button("Jogar de novo", true)
	journal_button = MenuStyle.make_button("Diário do explorador")
	menu_button = MenuStyle.make_button("Menu inicial")
	quit_button = MenuStyle.make_button("Sair")
	for button: Button in [replay_button, journal_button, menu_button, quit_button]:
		button.custom_minimum_size = Vector2(300, 64)
		buttons.add_child(button)

	replay_button.pressed.connect(Game.start_new_game)
	journal_button.pressed.connect(journal_screen_open)
	menu_button.pressed.connect(func() -> void: Game.go_to(Game.START_SCENE))
	quit_button.pressed.connect(Game.quit_game)


## Ficha pequena do animal: foto, nome, nome científico e se foi ajudado.
func _make_species_card(species_id: String) -> Control:
	var data: Dictionary = SpeciesDB.get_data(species_id)
	var helped: bool = Journal.get_state(species_id) == Journal.HELPED

	var panel := PanelContainer.new()
	panel.add_theme_stylebox_override("panel", MenuStyle.panel_style())
	var box := VBoxContainer.new()
	box.custom_minimum_size = Vector2(380, 0)
	box.add_theme_constant_override("separation", 8)
	panel.add_child(box)

	var picture := TextureRect.new()
	picture.custom_minimum_size = Vector2(0, 190)
	picture.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	picture.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	if str(data["imagem"]) != "":
		picture.texture = load(str(data["imagem"]))
	box.add_child(picture)

	var name_label := Label.new()
	name_label.text = str(data["nome"])
	name_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	name_label.add_theme_font_size_override("font_size", 36)
	name_label.add_theme_color_override("font_color", MenuStyle.INK)
	box.add_child(name_label)

	var scientific := Label.new()
	scientific.text = str(data["cientifico"])
	scientific.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	scientific.add_theme_font_size_override("font_size", 22)
	scientific.add_theme_color_override("font_color", Color(0.45, 0.33, 0.22))
	box.add_child(scientific)

	var status := Label.new()
	status.text = "Ajudada" if helped else "Não encontrada"
	status.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	status.add_theme_font_size_override("font_size", 26)
	status.add_theme_color_override("font_color", Color(0.16, 0.46, 0.22) if helped else Color(0.5, 0.45, 0.4))
	box.add_child(status)
	species_labels.append(status)
	return panel


func journal_screen_open() -> void:
	journal_screen.open()


func _on_journal_toggled(is_open: bool) -> void:
	if not is_open:
		journal_button.grab_focus()
