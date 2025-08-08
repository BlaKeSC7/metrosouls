extends Control

@onready var label_info = $LabelInfo
@onready var label_controles = $LabelControles

var jugador = null

func _ready():
	# Buscar el jugador en la escena
	jugador = get_tree().get_first_node_in_group("jugador")
	if not jugador:
		# Si no está en grupo, buscar por nombre
		jugador = get_tree().get_first_node_in_group("Player")
	
	# Configurar el label de información
	if label_info:
		label_info.text = "Información de Debug"
		label_info.add_theme_font_size_override("font_size", 12)
		label_info.add_theme_color_override("font_color", Color.WHITE)
	
	# Configurar el label de controles
	if label_controles:
		label_controles.text = "Controles:\nWASD - Movimiento\nJ - Atacar\nK - Dash\nE - Interactuar"
		label_controles.add_theme_font_size_override("font_size", 10)
		label_controles.add_theme_color_override("font_color", Color.YELLOW)
		label_controles.position = Vector2(10, 150)

func _process(delta):
	if not jugador:
		return
	
	actualizar_info_jugador()

func actualizar_info_jugador():
	if not label_info or not jugador:
		return
	
	var info_text = "=== INFORMACIÓN DEL JUGADOR ===\n"
	
	# Información de vida
	if jugador.has_method("obtener_vida"):
		var vida = jugador.obtener_vida()
		info_text += "Vida: " + str(vida.actual) + "/" + str(vida.maxima) + " (" + str(int(vida.porcentaje)) + "%)\n"
	
	# Estado actual
	if jugador.has_method("get") and jugador.get("estado_actual") != null:
		var estados = ["IDLE", "MOVIENDO", "ATACANDO", "DASH"]
		info_text += "Estado: " + estados[jugador.estado_actual] + "\n"
	
	# Posición
	info_text += "Posición: " + str(jugador.global_position.round()) + "\n"
	
	# Cooldowns
	if jugador.has_method("get"):
		if jugador.get("puede_atacar") != null:
			info_text += "Puede Atacar: " + ("Sí" if jugador.puede_atacar else "No") + "\n"
		if jugador.get("puede_hacer_dash") != null:
			info_text += "Puede Dash: " + ("Sí" if jugador.puede_hacer_dash else "No") + "\n"
	
	# Enemigos en rango
	if jugador.has_method("get") and jugador.get("enemigos_en_rango") != null:
		info_text += "Enemigos en Rango: " + str(jugador.enemigos_en_rango.size()) + "\n"
	
	# FPS
	info_text += "FPS: " + str(Engine.get_frames_per_second()) + "\n"
	
	label_info.text = info_text

func mostrar_mensaje(mensaje: String, duracion: float = 3.0):
	# Crear un label temporal para mostrar mensajes
	var label_mensaje = Label.new()
	label_mensaje.text = mensaje
	label_mensaje.add_theme_font_size_override("font_size", 16)
	label_mensaje.add_theme_color_override("font_color", Color.CYAN)
	label_mensaje.position = Vector2(get_viewport().size.x / 2 - 100, get_viewport().size.y / 2)
	
	add_child(label_mensaje)
	
	# Remover después del tiempo especificado
	await get_tree().create_timer(duracion).timeout
	label_mensaje.queue_free()

func _input(event):
	# Tecla F1 para mostrar/ocultar debug
	if event.is_action_pressed("ui_cancel") and event.keycode == KEY_F1:
		visible = !visible
		print("Debug UI: ", "Visible" if visible else "Oculta")
