extends StaticBody2D

@export var cofre_id: String = "cofre_1"  # ID d	el cofre para configurar su contenido
@export var ui_cofre_scene: PackedScene

var player_in_range = false
var abierto = false
var UI_Cofre: Control
var icono_interaccion: Sprite2D  # Icono de la E

func _ready():
	print("=== COFRE INICIALIZANDO ===")
	print("Cofre ID: ", cofre_id)
	
	# Buscar el icono de interacción
	icono_interaccion = $Icono
	if icono_interaccion:
		icono_interaccion.visible = false
		print("Icono de interacción encontrado")
	else:
		print("WARNING: No se encontró el nodo Icono")
	
	# Buscar el Area2D para detectar al jugador
	var area_2d = $Area2D
	if area_2d:
		area_2d.body_entered.connect(_on_area_2d_body_entered)
		area_2d.body_exited.connect(_on_area_2d_body_exited)
		print("Area2D conectado correctamente")
	else:
		print("ERROR: No se encontró Area2D")
	
	# Buscar la UI del cofre en la escena
	UI_Cofre = get_tree().get_first_node_in_group("ui_cofre")
	if UI_Cofre:
		print("UI_Cofre encontrada en la escena")
		UI_Cofre.ui_closed.connect(_on_ui_closed)
		# Configurar el ID del cofre en la UI
		if UI_Cofre.has_method("set_cofre_id"):
			UI_Cofre.set_cofre_id(cofre_id)
		else:
			UI_Cofre.cofre_id = cofre_id
	else:
		print("ERROR: No se encontró UI_Cofre en la escena")
		# Buscar por nombre
		UI_Cofre = get_tree().get_first_node_in_group("ui_cofre")
		if not UI_Cofre:
			UI_Cofre = find_child("UI_Cofre", true, false)
		if UI_Cofre:
			print("UI_Cofre encontrada por búsqueda")
			UI_Cofre.ui_closed.connect(_on_ui_closed)
			if UI_Cofre.has_method("set_cofre_id"):
				UI_Cofre.set_cofre_id(cofre_id)
			else:
				UI_Cofre.cofre_id = cofre_id
		else:
			print("ERROR: No se pudo encontrar UI_Cofre")
	
	print("Cofre inicializado correctamente")

func _process(delta):
	if player_in_range and Input.is_action_just_pressed("interactuar") and not abierto:
		print("=== INTERACTUANDO CON COFRE ===")
		interactuar()

func _on_area_2d_body_entered(body):
	print("=== JUGADOR ENTRÓ AL ÁREA ===")
	if body.name == "Jugador":
		player_in_range = true
		print("Player detectado en el área")
		# Mostrar icono de interacción
		if icono_interaccion:
			icono_interaccion.visible = true
			print("Icono de interacción mostrado")

func _on_area_2d_body_exited(body):
	print("=== JUGADOR SALIÓ DEL ÁREA ===")
	if body.name == "Jugador":
		player_in_range = false
		print("Player salió del área")
		# Ocultar icono de interacción
		if icono_interaccion:
			icono_interaccion.visible = false
			print("Icono de interacción ocultado")

func interactuar():
	print("=== ABRIENDO COFRE ===")
	if UI_Cofre:
		abierto = true
		# Ocultar icono de interacción
		if icono_interaccion:
			icono_interaccion.visible = false
		UI_Cofre.mostrar_contenido()
		print("Cofre abierto")
	else:
		print("ERROR: No se puede abrir el cofre - UI no encontrada")

func _on_ui_closed():
	print("=== COFRE CERRADO ===")
	abierto = false
