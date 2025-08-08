extends ObjetoInteractuable

@onready var sprite = $Sprite2D
@onready var animacion = $AnimatedSprite2D

@export var escena_destino: String = ""
@export var posicion_destino: Vector2 = Vector2.ZERO
@export var requiere_llave: bool = false
@export var llave_requerida: String = ""

var esta_abierta = false
var esta_bloqueada = false

func _ready():
	super._ready()
	nombre_objeto = "Puerta"
	descripcion = "Una puerta"
	
	# Configurar el sprite inicial
	if sprite:
		sprite.texture = preload("res://assets/Cute_Fantasy_Free/Cute_Fantasy_Free/Outdoor decoration/Door_Wood.png")

func interactuar():
	if esta_bloqueada:
		mostrar_mensaje_bloqueada()
	elif esta_abierta:
		entrar_puerta()
	else:
		abrir_puerta()

func abrir_puerta():
	if requiere_llave:
		if tiene_llave():
			esta_abierta = true
			mostrar_mensaje_apertura()
			# Cambiar sprite a puerta abierta
			if sprite:
				sprite.modulate = Color(0.7, 0.7, 0.7)
		else:
			mostrar_mensaje_sin_llave()
	else:
		esta_abierta = true
		mostrar_mensaje_apertura()
		# Cambiar sprite a puerta abierta
		if sprite:
			sprite.modulate = Color(0.7, 0.7, 0.7)

func entrar_puerta():
	if escena_destino != "":
		cambiar_escena()
	else:
		print("Entrando por la puerta...")
		# Aquí podrías agregar efectos de transición

func cambiar_escena():
	print("Cambiando a escena: ", escena_destino)
	# Aquí implementarías el cambio de escena
	# get_tree().change_scene_to_file(escena_destino)
	
	# Si hay posición específica, también la configurarías
	if posicion_destino != Vector2.ZERO:
		# PlayerStats.set_position(posicion_destino)
		pass

func tiene_llave() -> bool:
	# Aquí verificarías si el jugador tiene la llave requerida
	# return Inventory.has_item(llave_requerida)
	return false  # Por ahora siempre retorna false

func mostrar_mensaje_bloqueada():
	print("La puerta está bloqueada")

func mostrar_mensaje_sin_llave():
	print("Necesitas una llave para abrir esta puerta")

func mostrar_mensaje_apertura():
	print("Has abierto la puerta")

func obtener_descripcion() -> String:
	if esta_bloqueada:
		return "Una puerta bloqueada"
	elif esta_abierta:
		return "Una puerta abierta"
	elif requiere_llave:
		return "Una puerta cerrada que requiere una llave"
	else:
		return "Una puerta cerrada"
