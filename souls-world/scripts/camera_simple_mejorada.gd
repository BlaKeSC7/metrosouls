extends Camera2D

# Cámara simple mejorada con mejor detección del jugador
@export var deadzone_width: float = 120.0
@export var deadzone_height: float = 68.0
@export var camera_speed: float = 6.0
@export var jugador_path: NodePath = ""

var target: Node2D

func _ready():
	# Esperar un frame para que la escena se cargue completamente
	await get_tree().process_frame
	
	# Buscar el jugador
	target = encontrar_jugador()
	
	if target:
		print("✅ Cámara conectada al jugador: ", target.name)
		print("📏 Deadzone: ", deadzone_width, "x", deadzone_height)
		print("⚡ Velocidad: ", camera_speed)
	else:
		print("❌ No se encontró el jugador - intentando métodos alternativos...")
		# Intentar métodos alternativos
		target = buscar_alternativo()
		if target:
			print("✅ Cámara conectada al jugador (método alternativo): ", target.name)

func encontrar_jugador() -> Node2D:
	# Método 1: Usar el path específico si está configurado
	if jugador_path and has_node(jugador_path):
		return get_node(jugador_path)
	
	# Método 2: Buscar en grupo "player"
	var jugador = get_tree().get_first_node_in_group("player")
	if jugador:
		return jugador
	
	# Método 3: Buscar por nombre específico
	var escena_actual = get_tree().current_scene
	if escena_actual:
		# Buscar "Jugador" en la escena
		var nodo_jugador = escena_actual.get_node_or_null("Jugador")
		if nodo_jugador:
			return nodo_jugador
		
		# Buscar "jugador" en la escena
		nodo_jugador = escena_actual.get_node_or_null("jugador")
		if nodo_jugador:
			return nodo_jugador
	
	return null

func buscar_alternativo() -> Node2D:
	# Buscar cualquier CharacterBody2D que parezca ser el jugador
	var escena_actual = get_tree().current_scene
	if escena_actual:
		for nodo in escena_actual.get_children():
			if nodo is CharacterBody2D:
				# Verificar si tiene componentes típicos del jugador
				if nodo.has_node("AnimatedSprite2D") or nodo.has_node("Sprite2D"):
					return nodo
	
	return null

func _physics_process(delta):
	if not target:
		# Intentar encontrar el jugador nuevamente
		target = encontrar_jugador()
		return
	
	# Calcular distancia al jugador
	var distance = target.global_position - global_position
	
	# Verificar si está fuera de la deadzone
	var should_move_x = abs(distance.x) > deadzone_width / 2
	var should_move_y = abs(distance.y) > deadzone_height / 2
	
	# Mover la cámara
	if should_move_x or should_move_y:
		var move_vector = Vector2.ZERO
		
		if should_move_x:
			move_vector.x = distance.x - (deadzone_width / 2) * sign(distance.x)
		
		if should_move_y:
			move_vector.y = distance.y - (deadzone_height / 2) * sign(distance.y)
		
		# Aplicar movimiento suave
		global_position += move_vector * camera_speed * delta
