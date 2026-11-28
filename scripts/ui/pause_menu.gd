class_name PauseMenu
extends CanvasLayer
## Menu de pausa das fases: Esc abre e fecha. Oferece continuar, recomeçar a fase
## e voltar ao menu inicial, e lembra os controles.
##
## Só abre se nada mais estiver pausando o jogo (introdução, ficha, diário).

## Cena da fase atual, para "Recomeçar a fase". A fase preenche ao criar o menu.
var restart_path: String = ""

var resume_button: Button
var restart_button: Button
var menu_button: Button
var panel_root: Control


func _ready() -> void:
	layer = 20
	process_mode = Node.PROCESS_MODE_ALWAYS
	visible = false
	_build()


func _exit_tree() -> void:
	# Se a fase for descarregada com a pausa aberta, não deixa o jogo pausado.
	if visible and is_inside_tree():
		get_tree().paused = false


func _unhandled_input(event: InputEvent) -> void:
	if not event.is_action_pressed("ui_cancel"):
		return
	if visible:
		close()
	elif not get_tree().paused:
		open()
	else:
		return
	get_viewport().set_input_as_handled()


func open() -> void:
	if visible or get_tree().paused:
		return
	visible = true
	get_tree().paused = true
	resume_button.grab_focus()


func close() -> void:
	if not visible:
		return
	visible = false
	get_tree().paused = false


func _build() -> void:
	panel_root = Control.new()
	panel_root.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(panel_root)

	var dim := ColorRect.new()
	dim.set_anchors_preset(Control.PRESET_FULL_RECT)
	dim.color = Color(0, 0, 0, 0.6)
	panel_root.add_child(dim)

	var center := CenterContainer.new()
	center.set_anchors_preset(Control.PRESET_FULL_RECT)
	panel_root.add_child(center)

	var panel := PanelContainer.new()
	panel.add_theme_stylebox_override("panel", MenuStyle.panel_style())
	center.add_child(panel)

	var box := VBoxContainer.new()
	box.custom_minimum_size = Vector2(640, 0)
	box.add_theme_constant_override("separation", 16)
	panel.add_child(box)

	var heading := Label.new()
	heading.text = "Jogo pausado"
	heading.add_theme_font_size_override("font_size", 44)
	heading.add_theme_color_override("font_color", MenuStyle.INK)
	box.add_child(heading)

	box.add_child(MenuStyle.make_controls_list())

	resume_button = MenuStyle.make_button("Continuar", true)
	restart_button = MenuStyle.make_button("Recomeçar a fase")
	menu_button = MenuStyle.make_button("Menu inicial")
	box.add_child(resume_button)
	box.add_child(restart_button)
	box.add_child(menu_button)

	resume_button.pressed.connect(close)
	restart_button.pressed.connect(_on_restart_pressed)
	menu_button.pressed.connect(_on_menu_pressed)


func _on_restart_pressed() -> void:
	visible = false
	if restart_path == "":
		get_tree().paused = false
		get_tree().reload_current_scene()
	else:
		Game.go_to(restart_path)


func _on_menu_pressed() -> void:
	visible = false
	Game.go_to(Game.START_SCENE)
