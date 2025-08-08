extends StaticBody2D
class_name ObjetoInteractuable

@export var nombre_objeto: String = "Objeto"
@export var descripcion: String = "Un objeto interactuable"

var esta_abierto = false
var puede_interactuar = true

func _ready():
	# Asegurar que el objeto tenga un CollisionShape2D
	if not has_node("CollisionShape2D"):
		print("ADVERTENCIA: ", nombre_objeto, " no tiene CollisionShape2D")

func es_interactuable() -> bool:
	return puede_interactuar

func interactuar():
	# Método base que debe ser sobrescrito por las clases hijas
	print("Interactuando con: ", nombre_objeto)

func obtener_descripcion() -> String:
	return descripcion

func obtener_nombre() -> String:
	return nombre_objeto
