extends Camera2D

# Cámara simple con deadzone
@export var deadzone_width: float = 120.0
@export var deadzone_height: float = 68.0
@export var camera_speed: float = 6.0

var target: Node2D

func _ready():
	# Buscar el jugador de múltiples maneras
	target = buscar_jugador()
	
	if target:
		print("✅ Cámara conectada al jugador: ", target.name)
		print("📏 Deadzone: ", deadzone_width, "x", deadzone_height)
		print("⚡ Velocidad: ", camera_speed)
	else:
		print("❌ No se encontró el jugador")
		# Intentar buscar después de un frame
		await get_tree().process_frame
		target = buscar_jugador()
		if target:
			print("✅ Cámara conectada al jugador (retrasado): ", target.name)

func buscar_jugador() -> Node2D:
	# Método 1: Buscar en grupo "player"
	var jugador = get_tree().get_first_node_in_group("player")
	if jugador:
		return jugador
	
	# Método 2: Buscar por nombre "Jugador" en la escena actual
	var escena_actual = get_tree().current_scene
	if escena_actual:
		jugador = escena_actual.get_node_or_null("Jugador")
		if jugador:
			return jugador
	
	# Método 3: Buscar cualquier CharacterBody2D en la escena
	if escena_actual:
		for node in escena_actual.get_children():
			if node is CharacterBody2D and node.has_method("_physics_process"):
				return node
	
	# Método 4: Búsqueda adicional (ya tenemos escena_actual)
	if escena_actual:
		# Buscar en subnodos más profundos
		for child in escena_actual.get_children():
			if child is Node2D:
				var sub_jugador = child.get_node_or_null("Jugador")
				if sub_jugador:
					return sub_jugador
	
	return null

func _physics_process(delta):
	if not target:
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
