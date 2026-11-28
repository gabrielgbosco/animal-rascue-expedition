extends Node2D
## Script da Fase 2 (Montanhas): a cabra-montesa está presa numa plataforma alta.
##
## O jogador pega pedras, cada uma com a massa escrita nela, e as larga na
## gangorra. Massa do lado da margem levanta o lado da cabra. Quando a diferença
## chega a 3 kg, a tábua vira uma rampa até a plataforma. O jogador precisa somar
## os pesos (g e kg) para escolher as pedras.
##
## O mundo (margem, abismo, plataforma, gangorra, pedras e cabra) é montado aqui
## em código, com as medidas em constantes, para a geometria da gangorra ficar
## junto das contas que a descrevem.

## Altura do chão da margem.
const GROUND_Y: float = 820.0
## Borda direita da margem: o abismo começa aqui.
const BANK_EDGE_X: float = 885.0
## Chão do abismo, embaixo da gangorra.
const PIT_FLOOR_Y: float = 1080.0
## Início da plataforma da cabra (parede do penhasco).
const PLATEAU_X: float = 1358.0
## Altura do topo da plataforma: 250 px acima da margem, alto demais para pular.
const PLATEAU_Y: float = 570.0
## Fim do mundo à direita.
const WORLD_RIGHT: float = 3300.0
## Apoio da gangorra (pivô). Fica a LEFT_ARM * sen(20°) abaixo da margem, para
## que o braço da margem repousa exatamente no nível do chão.
const SEESAW_PIVOT: Vector2 = Vector2(1000.0, 871.0)
## Posição da cabra, sobre a plataforma.
const GOAT_X: float = 1720.0
## Onde o jogador aparece (e reaparece, se cair).
const SPAWN_POINT: Vector2 = Vector2(160.0, 600.0)
## Abaixo desta altura, o jogador caiu no abismo.
const FALL_LIMIT_Y: float = 1500.0
## Imagens do chão (as mesmas da floresta): terra e a faixa de grama com raízes.
const GROUND_DIRT_TEXTURE: String = "res://assets/generated/ground_band.png"
const GROUND_GRASS_TEXTURE: String = "res://assets/generated/ground_band2.png"
## Escala das imagens do chão no mundo.
const GROUND_SCALE: float = 1.2
## Pedras no início da fase: x na margem e massa em gramas (escrita na pedra).
## Com elas, há duas combinações que dão 3 kg do lado da margem: 2 kg + 1 kg,
## ou 2 kg + 500 g + 500 g. Sem a pedra de 2 kg, nenhuma combinação chega.
const STONE_LAYOUT: Array = [
	{"x": 200.0, "grams": 500.0},
	{"x": 340.0, "grams": 2000.0},
	{"x": 480.0, "grams": 1000.0},
	{"x": 620.0, "grams": 500.0},
]

const OBJECTIVE_TEXT: String = "A cabra-montesa está presa numa plataforma alta. Para a rampa chegar até ela, o lado da margem precisa pesar 3 kg a mais que o lado da cabra."
const INTRO_TEXT: String = "A cabra-montesa ficou presa numa plataforma alta, longe do caminho.\n\nCada pedra tem o peso escrito nela: g é grama e kg é quilo (1 kg = 1000 g). Aperte E perto de uma pedra para pegá-la. Com ela na mão, aperte E de novo, com os pés no chão, para largá-la na gangorra.\n\nA gangorra sobe o lado da cabra quando o lado da margem pesa mais. A rampa chega à plataforma quando a diferença for de 3 kg. Some os pesos antes de largar!\n\nCâmera: aperte F para fotografar um animal na tela. Aperte J para abrir o diário."

@onready var hud: CanvasLayer = $HUD
@onready var intro_modal: IntroModal = $IntroModal
@onready var curiosity_card: CuriosityCard = $CuriosityCard
@onready var player: Player = $player

var seesaw: Seesaw
var goat: Goat

## Último ângulo da gangorra, para dizer se o lado da cabra subiu ou desceu.
var _last_angle: float = Seesaw.REST_DEG


func _ready() -> void:
	_build_world()

	player.photo_taken.connect(_on_photo_taken)
	player.photo_missed.connect(_on_photo_missed)
	player.stone_picked.connect(_on_stone_picked)
	player.carry_blocked.connect(_on_carry_blocked)
	seesaw.tilt_changed.connect(_on_tilt_changed)
	seesaw.ramp_ready.connect(_on_ramp_ready)
	goat.helped.connect(_on_goat_helped)
	curiosity_card.replay_requested.connect(_on_replay_requested)
	curiosity_card.next_requested.connect(_on_next_requested)

	# Câmera e diário: mesmos ícones e atalhos da floresta.
	var journal_screen := JournalScreen.new()
	add_child(journal_screen)
	var toolbar := ExplorerToolbar.new()
	add_child(toolbar)
	toolbar.watch_journal(journal_screen)
	toolbar.watch_camera(player)

	# Esc: pausa, com opção de recomeçar a fase ou voltar ao menu.
	var pause_menu := PauseMenu.new()
	pause_menu.restart_path = scene_file_path
	add_child(pause_menu)

	# Esta fase não tem "Progresso: X / Y" (a gangorra mostra o resultado na inclinação).
	hud.progress_label.visible = false
	hud.set_objective(OBJECTIVE_TEXT)
	intro_modal.show_intro("Fase 2 de 2 — A Gangorra da Cabra", INTRO_TEXT)


func _process(_delta: float) -> void:
	if player.global_position.y > FALL_LIMIT_Y:
		player.respawn_at(SPAWN_POINT)
		hud.flash("Você caiu no abismo. Voltou para a margem.")


## Gangorra: massa do lado da margem levanta o lado da cabra. A mensagem só diz
## para que lado a tábua foi; o jogador precisa somar os pesos sozinho.
func _on_tilt_changed(angle: float) -> void:
	if angle > _last_angle + 0.5:
		hud.flash("O lado da cabra está subindo.")
	elif angle < _last_angle - 0.5:
		hud.flash("O lado da cabra está descendo.")
	_last_angle = angle


func _on_ramp_ready() -> void:
	hud.set_objective("A rampa chegou até a cabra! Suba pela gangorra e ajude o animal.")
	hud.flash("A rampa chegou à plataforma!")


func _on_stone_picked(stone: Stone) -> void:
	hud.flash("Você pegou a pedra de %s." % Stone.label_for(stone.mass_grams))


func _on_carry_blocked() -> void:
	hud.flash("Largue a pedra com os dois pés no chão.")


func _on_photo_taken(species_id: String, is_new: bool) -> void:
	var species_name: String = SpeciesDB.get_data(species_id)["nome"]
	if is_new:
		hud.flash("Você observou: %s. Veja no diário (J)." % species_name)
	elif Journal.get_state(species_id) == Journal.HELPED:
		hud.flash("%s já está completo no seu diário (J)." % species_name)
	else:
		hud.flash("Você já fotografou: %s. Ajude o animal para completar a ficha." % species_name)


func _on_photo_missed() -> void:
	hud.flash("Nenhum animal à vista. Procure um animal na tela e aperte F.")


## A cabra foi ajudada: libera a ficha completa depois que ela desce da plataforma.
func _on_goat_helped() -> void:
	Journal.help(goat.species_id)
	hud.flash("A cabra desceu da plataforma. Obrigada por ajudar!")
	hud.set_objective("Missão cumprida!")
	goat.walk_away()
	await get_tree().create_timer(1.5).timeout

	var data: Dictionary = SpeciesDB.get_data(goat.species_id)
	var image: Texture2D = (load(data["imagem"]) as Texture2D) if data["imagem"] != "" else null
	curiosity_card.show_card(
		image,
		data["nome"],
		data["cientifico"],
		data["habitat"],
		data["alimentacao"],
		data["curiosidade"],
		data["fonte"],
		Game.next_label_after(scene_file_path)
	)


func _on_replay_requested() -> void:
	Game.go_to(scene_file_path)


## Última fase: o botão da ficha leva à tela final.
func _on_next_requested() -> void:
	Game.go_to(Game.next_scene_after(scene_file_path))


## Monta o cenário, a gangorra, as pedras e a cabra.
func _build_world() -> void:
	# Céu bem maior que o mundo, para a câmera nunca mostrar o vazio.
	_add_rect(Rect2(-600.0, -900.0, WORLD_RIGHT + 3000.0, 2400.0), Color(0.6, 0.85, 1.0), -10)

	# Montanhas ao fundo (silhuetas simples).
	var far_peaks: Array = [
		[Vector2(-300.0, GROUND_Y), Vector2(120.0, 330.0), Vector2(520.0, GROUND_Y)],
		[Vector2(400.0, GROUND_Y), Vector2(820.0, 260.0), Vector2(1240.0, GROUND_Y)],
		[Vector2(1100.0, GROUND_Y), Vector2(1800.0, 300.0), Vector2(2500.0, GROUND_Y)],
	]
	for peak: Array in far_peaks:
		var silhouette := Polygon2D.new()
		silhouette.polygon = PackedVector2Array(peak)
		silhouette.color = Color(0.5, 0.6, 0.78)
		silhouette.z_index = -8
		add_child(silhouette)

	# Abismo entre a margem e a plataforma (o visual vai bem abaixo do chão de colisão).
	_add_rect(Rect2(BANK_EDGE_X, GROUND_Y, PLATEAU_X - BANK_EDGE_X, 900.0), Color(0.28, 0.17, 0.1), -3)
	_add_static(Rect2(BANK_EDGE_X, PIT_FLOOR_Y, PLATEAU_X - BANK_EDGE_X, 60.0))

	# Margem do jogador.
	_add_ground(Rect2(-600.0, GROUND_Y, BANK_EDGE_X + 600.0, 900.0), -2)
	_add_static(Rect2(-600.0, GROUND_Y, BANK_EDGE_X + 600.0, 900.0))

	var tuft: Texture2D = load("res://assets/generated/grass_tuft.png")
	for tuft_x: float in [420.0, 760.0]:
		var sprite := Sprite2D.new()
		sprite.texture = tuft
		sprite.scale = Vector2(0.6, 0.6)
		sprite.position = Vector2(tuft_x, GROUND_Y - 6.0)
		sprite.z_index = -2
		add_child(sprite)

	# Plataforma alta da cabra (parede do penhasco à direita).
	_add_ground(Rect2(PLATEAU_X, PLATEAU_Y, WORLD_RIGHT - PLATEAU_X, 900.0), 1)
	# Sombra na parede do penhasco, para a plataforma parecer um degrau alto.
	_add_rect(Rect2(PLATEAU_X, PLATEAU_Y, 14.0, 900.0), Color(0.15, 0.09, 0.05, 0.55), 1)
	_add_static(Rect2(PLATEAU_X, PLATEAU_Y, WORLD_RIGHT - PLATEAU_X, 900.0))
	# Parede no fim do mundo: o jogador não cai no vazio à direita.
	_add_static(Rect2(WORLD_RIGHT, PLATEAU_Y - 600.0, 60.0, 1500.0))

	# Apoio e pivô da gangorra (fixos, não giram).
	_add_rect(Rect2(SEESAW_PIVOT.x - 12.0, SEESAW_PIVOT.y, 24.0, PIT_FLOOR_Y - SEESAW_PIVOT.y), Color(0.35, 0.23, 0.12), -2)
	var fulcrum := Polygon2D.new()
	fulcrum.polygon = PackedVector2Array([Vector2(-34.0, 48.0), Vector2(34.0, 48.0), Vector2(0.0, 0.0)])
	fulcrum.position = SEESAW_PIVOT
	fulcrum.color = Color(0.35, 0.23, 0.12)
	fulcrum.z_index = -2
	add_child(fulcrum)

	seesaw = Seesaw.new()
	seesaw.position = SEESAW_PIVOT
	seesaw.z_index = -1
	add_child(seesaw)

	goat = Goat.new()
	goat.position = Vector2(GOAT_X, PLATEAU_Y)
	add_child(goat)

	for entry: Dictionary in STONE_LAYOUT:
		var stone := Stone.new()
		stone.mass_grams = float(entry["grams"])
		var center := Vector2(float(entry["x"]), GROUND_Y - Stone.size_for(stone.mass_grams).y / 2.0)
		stone.position = center
		stone.home_position = center
		stone.home_parent = self
		add_child(stone)


## Chão de terra com grama no topo, com as mesmas imagens da floresta. As imagens
## se repetem para cobrir áreas de qualquer tamanho.
func _add_ground(rect: Rect2, z: int) -> void:
	var grass_texture: Texture2D = load(GROUND_GRASS_TEXTURE)
	# Faixa de cima: grama e raízes (imagem inteira, repetida na horizontal).
	var grass := Sprite2D.new()
	grass.texture = grass_texture
	grass.centered = false
	grass.region_enabled = true
	grass.region_rect = Rect2(0.0, 0.0, rect.size.x / GROUND_SCALE, float(grass_texture.get_height()))
	grass.texture_repeat = CanvasItem.TEXTURE_REPEAT_ENABLED
	grass.scale = Vector2(GROUND_SCALE, GROUND_SCALE)
	grass.position = rect.position
	grass.z_index = z
	add_child(grass)

	# Abaixo dela, só terra, repetida até o fim da área.
	var band_height: float = grass_texture.get_height() * GROUND_SCALE
	var dirt := Sprite2D.new()
	dirt.texture = load(GROUND_DIRT_TEXTURE)
	dirt.centered = false
	dirt.region_enabled = true
	dirt.region_rect = Rect2(0.0, 0.0, rect.size.x / GROUND_SCALE, maxf(rect.size.y - band_height, 0.0) / GROUND_SCALE)
	dirt.texture_repeat = CanvasItem.TEXTURE_REPEAT_ENABLED
	dirt.scale = Vector2(GROUND_SCALE, GROUND_SCALE)
	dirt.position = rect.position + Vector2(0.0, band_height)
	dirt.z_index = z
	add_child(dirt)


func _add_rect(rect: Rect2, color: Color, z: int) -> ColorRect:
	var node := ColorRect.new()
	node.position = rect.position
	node.size = rect.size
	node.color = color
	node.z_index = z
	add_child(node)
	return node


func _add_static(rect: Rect2) -> void:
	var body := StaticBody2D.new()
	body.position = rect.get_center()
	var shape := CollisionShape2D.new()
	var box := RectangleShape2D.new()
	box.size = rect.size
	shape.shape = box
	body.add_child(shape)
	add_child(body)
