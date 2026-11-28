class_name SpeciesDB
extends RefCounted
## Catálogo de espécies do jogo (GDD, seções 9 e 6.3).
##
## Cada entrada traz os campos da ficha e a fonte consultada (GDD, Pilar 4:
## todo fato do jogo precisa ter referência). Só entram aqui os animais que
## aparecem nas fases entregues; novas fases acrescentam novas entradas.

const SPECIES: Dictionary = {
	"tartaruga": {
		"nome": "Tartaruga",
		"cientifico": "Ordem Testudines",
		"habitat": "rios, lagos, oceanos, florestas e até desertos (varia conforme a espécie)",
		"alimentacao": "varia conforme a espécie: algumas comem só plantas, outras comem peixes, caracóis e insetos, e muitas comem os dois",
		"curiosidade": "Algumas tartarugas vivem mais de 100 anos. Um jabuti-de-aldabra chegou a viver 152 anos! A casca faz parte do corpo e protege o animal dos predadores.",
		"imagem": "res://assets/generated/turtle_base.png",
		"fonte": "Mitchell e Buhlmann, Virginia Tech (publicação 420-529); Zoológico de San Diego (Animals & Plants).",
	},
	"cabra-montesa": {
		"nome": "Cabra-montesa",
		"cientifico": "Capra pyrenaica",
		"habitat": "áreas rochosas de montanha, com penhascos, arbustos e florestas",
		"alimentacao": "capins e outras plantas na primavera e no verão; arbustos e plantas de galhos duros no outono e no inverno",
		"curiosidade": "A cabra-montesa vive em rochedos e chega a mais de 3.000 metros de altura. Ela sobe e desce a montanha ao longo do ano para achar comida e fugir da neve.",
		"imagem": "res://assets/generated/goat_base.png",
		"fonte": "Lista Vermelha da IUCN (Capra pyrenaica, Herrero et al., 2024); Galemys, v. 39 (dieta no Parque Nacional da Peneda-Gerês).",
	},
}


static func has_species(species_id: String) -> bool:
	return SPECIES.has(species_id)


static func get_data(species_id: String) -> Dictionary:
	return SPECIES.get(species_id, {})


static func ids() -> Array[String]:
	var result: Array[String] = []
	for key: String in SPECIES:
		result.append(key)
	return result
