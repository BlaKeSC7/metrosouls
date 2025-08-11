extends Node

# Sistema de armas de fantasía
class_name SistemaArmas

# Lista de armas disponibles (puedes agregar más)
var armas_disponibles = {
	"espada_basica": "res://assets/fantasy-weapon-icons-free/Individual/No_Outline/weapon_000.png",
	"espada_larga": "res://assets/fantasy-weapon-icons-free/Individual/No_Outline/weapon_001.png",
	"espada_curva": "res://assets/fantasy-weapon-icons-free/Individual/No_Outline/weapon_002.png",
	"hacha": "res://assets/fantasy-weapon-icons-free/Individual/No_Outline/weapon_003.png",
	"martillo": "res://assets/fantasy-weapon-icons-free/Individual/No_Outline/weapon_004.png",
	"lanza": "res://assets/fantasy-weapon-icons-free/Individual/No_Outline/weapon_005.png",
	"daga": "res://assets/fantasy-weapon-icons-free/Individual/No_Outline/weapon_006.png",
	"maza": "res://assets/fantasy-weapon-icons-free/Individual/No_Outline/weapon_007.png",
	"espada_magica": "res://assets/fantasy-weapon-icons-free/Individual/No_Outline/weapon_008.png",
	"katana": "res://assets/fantasy-weapon-icons-free/Individual/No_Outline/weapon_009.png"
}

# Configuraciones específicas para cada arma
var configuraciones_armas = {
	"espada_basica": {"escala": 2.0, "offset": Vector2(25, 0)},
	"espada_larga": {"escala": 2.2, "offset": Vector2(30, 0)},
	"espada_curva": {"escala": 2.0, "offset": Vector2(25, 0)},
	"hacha": {"escala": 1.8, "offset": Vector2(20, 0)},
	"martillo": {"escala": 1.5, "offset": Vector2(18, 0)},
	"lanza": {"escala": 2.5, "offset": Vector2(35, 0)},
	"daga": {"escala": 1.5, "offset": Vector2(15, 0)},
	"maza": {"escala": 1.8, "offset": Vector2(20, 0)},
	"espada_magica": {"escala": 2.0, "offset": Vector2(25, 0)},
	"katana": {"escala": 2.2, "offset": Vector2(28, 0)}
}

func obtener_arma(nombre_arma: String) -> Dictionary:
	if nombre_arma in armas_disponibles:
		var config = configuraciones_armas.get(nombre_arma, {"escala": 2.0, "offset": Vector2(25, 0)})
		return {
			"textura": load(armas_disponibles[nombre_arma]),
			"escala": config.escala,
			"offset": config.offset
		}
	else:
		print("⚠️ Arma no encontrada:", nombre_arma)
		return {}

func listar_armas_disponibles():
	print("🗡️ ARMAS DISPONIBLES:")
	for nombre in armas_disponibles.keys():
		print("   - " + nombre)
