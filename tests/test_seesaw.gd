extends Node
## Testes da regra da gangorra da Fase 2 (sem cena): equilíbrio de pesos,
## pedras e geometria da rampa.

const MOUNTAIN = preload("res://scripts/world/mountain.gd")

var failures: Array[String] = []


func check(condition: bool, message: String) -> void:
	if not condition:
		failures.append(message)


func test_sem_peso_a_tabua_fica_no_repouso() -> void:
	check(is_equal_approx(Seesaw.target_angle_deg(0.0), Seesaw.REST_DEG),
		"sem peso, a tábua deve ficar no repouso")


func test_peso_da_margem_levanta_o_lado_da_cabra() -> void:
	var loads: Array = [Vector2(-50.0, 500.0)]
	check(Seesaw.net_weight(loads) == 500.0, "massa do lado da margem deve contar a favor da subida")
	check(Seesaw.target_angle_deg(500.0) > Seesaw.REST_DEG, "massa da margem deve subir o lado da cabra")


func test_massa_do_lado_da_cabra_anula_o_da_margem() -> void:
	var loads: Array = [Vector2(-50.0, 1500.0), Vector2(80.0, 1500.0)]
	check(Seesaw.net_weight(loads) == 0.0, "massas iguais dos dois lados devem se anular")
	check(is_equal_approx(Seesaw.target_angle_deg(0.0), Seesaw.REST_DEG),
		"massas iguais devem voltar ao repouso")


func test_massa_so_do_lado_da_cabra_nao_sobe_a_tabua() -> void:
	var loads: Array = [Vector2(60.0, 3000.0)]
	check(Seesaw.net_weight(loads) < 0.0, "massa do lado da cabra deve contar contra a subida")
	check(is_equal_approx(Seesaw.target_angle_deg(-3000.0), Seesaw.REST_DEG),
		"massa do lado da cabra não deve abaixar a tábua além do repouso")


func test_uma_pedra_de_2_kg_nao_basta() -> void:
	check(Seesaw.target_angle_deg(2000.0) < Seesaw.RAMP_REACH_DEG,
		"2 kg sozinhos não devem alcançar a plataforma")


## As duas combinações da fase (com 2 kg + 1 kg, e 2 kg + 500 g + 500 g) chegam a
## 3 kg. Sem a pedra de 2 kg, nada chega.
func test_combinacoes_de_3_kg_alcancam_a_plataforma() -> void:
	check(Seesaw.target_angle_deg(2000.0 + 1000.0) >= Seesaw.RAMP_REACH_DEG,
		"2 kg + 1 kg deve alcançar a plataforma")
	check(Seesaw.target_angle_deg(2000.0 + 500.0 + 500.0) >= Seesaw.RAMP_REACH_DEG,
		"2 kg + 500 g + 500 g deve alcançar a plataforma")
	check(Seesaw.target_angle_deg(1000.0 + 500.0 + 500.0) < Seesaw.RAMP_REACH_DEG,
		"sem a pedra de 2 kg (1 kg + 500 g + 500 g) não deve alcançar")
	check(Seesaw.target_angle_deg(2000.0 + 500.0) < Seesaw.RAMP_REACH_DEG,
		"2 kg + 500 g ainda não deve alcançar")


func test_limite_da_rampa_e_exatamente_3_kg() -> void:
	check(Seesaw.target_angle_deg(Seesaw.RAMP_NET_GRAMS) >= Seesaw.RAMP_REACH_DEG,
		"3 kg de diferença deve alcançar a rampa")
	check(Seesaw.target_angle_deg(Seesaw.RAMP_NET_GRAMS - 100.0) < Seesaw.RAMP_REACH_DEG,
		"100 g a menos que 3 kg não deve alcançar a rampa")


func test_angulo_limitado_ao_maximo() -> void:
	check(is_equal_approx(Seesaw.target_angle_deg(100000.0), Seesaw.MAX_DEG),
		"a tábua não deve passar do ângulo máximo")


## Os rótulos e tamanhos seguem a massa: 500 g e 2 kg são lidos como o jogador lê na pedra.
func test_pedra_mostra_a_massa_e_pesada_e_maior() -> void:
	check(Stone.label_for(500.0) == "500 g", "500 g deve aparecer como '500 g' (obtido: %s)" % Stone.label_for(500.0))
	check(Stone.label_for(2000.0) == "2 kg", "2000 g deve aparecer como '2 kg' (obtido: %s)" % Stone.label_for(2000.0))
	check(Stone.size_for(2000.0).x > Stone.size_for(500.0).x, "pedra mais pesada deve ser maior")


## Geometria: o braço da margem repousa no chão e a ponta da rampa, no ângulo
## que alcança a plataforma, fica na altura da plataforma.
func test_geometria_do_repouso_e_da_rampa() -> void:
	var pivot_y: float = MOUNTAIN.SEESAW_PIVOT.y
	var rest_left_tip_y: float = pivot_y - Seesaw.LEFT_ARM * sin(deg_to_rad(-Seesaw.REST_DEG))
	check(absf(rest_left_tip_y - MOUNTAIN.GROUND_Y) < 2.0,
		"o braço da margem deve repousar no chão (y = %.1f)" % rest_left_tip_y)

	var ramp_tip_y: float = pivot_y - Seesaw.RIGHT_ARM * sin(deg_to_rad(Seesaw.RAMP_REACH_DEG))
	check(absf(ramp_tip_y - MOUNTAIN.PLATEAU_Y) < 6.0,
		"a ponta da rampa deve estar na altura da plataforma (y = %.1f)" % ramp_tip_y)

	# A plataforma tem que estar mais alta do que o pulo do jogador (~215 px),
	# senão a gangorra não seria necessária.
	var jump_height: float = 650.0 * 650.0 / (2.0 * 980.0)
	check(MOUNTAIN.GROUND_Y - MOUNTAIN.PLATEAU_Y > jump_height,
		"a plataforma deve estar mais alta que o pulo do jogador")
