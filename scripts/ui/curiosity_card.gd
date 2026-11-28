class_name CuriosityCard
extends CanvasLayer
## CuriosityCard — ficha do animal exibida ao concluir a missão.
##
## Mostra imagem, nome popular, nome científico, habitat, alimentação, uma
## curiosidade e a fonte (campos previstos no GDD) e oferece os botões
## "Jogar de novo" e, se a fase pedir, o que avança (ex.: "Próxima fase").
## Pausa a árvore enquanto está aberta. Reutilizável: cada fase chama
## [method show_card] com os dados do seu animal.

## Emitido quando o jogador pede para jogar a fase novamente.
signal replay_requested
## Emitido quando o jogador escolhe avançar (próxima fase ou final).
signal next_requested

@onready var picture: TextureRect = $Control/Panel/Margin/VBox/Content/Picture
@onready var name_label: Label = $Control/Panel/Margin/VBox/Content/Info/NameLabel
@onready var scientific_label: Label = $Control/Panel/Margin/VBox/Content/Info/ScientificLabel
@onready var habitat_label: Label = $Control/Panel/Margin/VBox/Content/Info/HabitatLabel
@onready var diet_label: Label = $Control/Panel/Margin/VBox/Content/Info/DietLabel
@onready var curiosity_label: Label = $Control/Panel/Margin/VBox/Content/Info/CuriosityLabel
@onready var source_label: Label = $Control/Panel/Margin/VBox/SourceLabel
@onready var replay_button: Button = $Control/Panel/Margin/VBox/Buttons/ReplayButton
@onready var next_button: Button = $Control/Panel/Margin/VBox/Buttons/NextButton


func _ready() -> void:
	# Continua processando mesmo com a árvore pausada (o jogo fica parado atrás).
	process_mode = Node.PROCESS_MODE_ALWAYS
	visible = false
	_apply_paper_style()
	replay_button.pressed.connect(_on_replay_pressed)
	next_button.pressed.connect(_on_next_pressed)


## Abre a ficha com os dados do animal. Pausa o jogo até o jogador escolher.
## [param source] é a fonte dos dados; [param next_text] mostra o botão de avançar
## (vazio = só "Jogar de novo").
func show_card(image: Texture2D, common_name: String, scientific_name: String,
		habitat: String, diet: String, curiosity: String,
		source: String = "", next_text: String = "") -> void:
	# Sem imagem, limpa a foto: senão a ficha mostra a tartaruga padrão da cena.
	picture.texture = image
	name_label.text = common_name
	scientific_label.text = "Nome científico: %s" % scientific_name
	habitat_label.text = "Habitat: %s" % habitat
	diet_label.text = "Alimentação: %s" % diet
	curiosity_label.text = "Curiosidade: %s" % curiosity
	source_label.text = "Fonte: %s" % source if source != "" else ""
	source_label.visible = source != ""
	next_button.visible = next_text != ""
	next_button.text = next_text
	visible = true
	get_tree().paused = true
	if next_button.visible:
		next_button.grab_focus()
	else:
		replay_button.grab_focus()


## Painel de papel e botões de madeira, como o diário e os menus (a ficha é opaca e legível).
func _apply_paper_style() -> void:
	var panel: PanelContainer = $Control/Panel
	var style: StyleBoxFlat = MenuStyle.panel_style()
	style.set_content_margin_all(4)
	panel.add_theme_stylebox_override("panel", style)

	var header: Label = $Control/Panel/Margin/VBox/Header
	header.add_theme_color_override("font_color", MenuStyle.GREEN_DARK)
	for label: Label in [name_label, scientific_label, habitat_label, diet_label, curiosity_label]:
		label.add_theme_color_override("font_color", MenuStyle.INK)
	source_label.add_theme_color_override("font_color", Color(0.45, 0.33, 0.22))
	MenuStyle.apply_button_style(replay_button, false, 26)
	MenuStyle.apply_button_style(next_button, true, 26)


func _on_replay_pressed() -> void:
	visible = false
	get_tree().paused = false
	replay_requested.emit()


func _on_next_pressed() -> void:
	visible = false
	get_tree().paused = false
	next_requested.emit()
