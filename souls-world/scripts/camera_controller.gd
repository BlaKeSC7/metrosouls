extends Camera2D

# Configuración de la cámara con deadzone
@export var deadzone_size: Vector2 = Vector2(120, 68)  # Tamaño de la zona muerta
@export var camera_speed: float = 6.0  # Velocidad de movimiento de la cámara
@export var smooth_camera: bool = true  # Si usar movimiento suave

# Referencia al jugador
var player: Node2D
var target_position: Vector2
var debug_mode: bool = true  # Para mostrar información de debug

func _ready():
	# Buscar el jugador automáticamente
	player = get_parent()
	if not player:
		print("❌ No se encontró el jugador para la cámara")
		return
	
	print("✅ Cámara configurada para seguir al jugador con deadzone")
	print("📏 Deadzone: ", deadzone_size)
	print("⚡ Velocidad de cámara: ", camera_speed)
	print("🔄 Movimiento suave: ", smooth_camera)
	print("🎮 Modo debug: ", debug_mode)

func _physics_process(delta):
	if not player:
		return
	
	# Calcular la distancia entre la cámara y el jugador
	var distance = player.global_position - global_position
	
	# Verificar si el jugador está fuera de la deadzone
	var should_move = false
	var move_direction = Vector2.ZERO
	
	# Verificar eje X
	if abs(distance.x) > deadzone_size.x / 2:
		should_move = true
		move_direction.x = distance.x - (deadzone_size.x / 2) * sign(distance.x)
		if debug_mode:
			print("📊 Eje X - Distancia: ", distance.x, " | Deadzone: ", deadzone_size.x / 2, " | Debería mover: ", should_move)
	
	# Verificar eje Y
	if abs(distance.y) > deadzone_size.y / 2:
		should_move = true
		move_direction.y = distance.y - (deadzone_size.y / 2) * sign(distance.y)
		if debug_mode:
			print("📊 Eje Y - Distancia: ", distance.y, " | Deadzone: ", deadzone_size.y / 2, " | Debería mover: ", should_move)
	
	# Mover la cámara si es necesario
	if should_move:
		if smooth_camera:
			# Movimiento suave
			global_position += move_direction * camera_speed * delta
			if debug_mode:
				print("🔄 Moviendo cámara suavemente: ", move_direction * camera_speed * delta)
		else:
			# Movimiento instantáneo
			global_position += move_direction
			if debug_mode:
				print("⚡ Moviendo cámara instantáneamente: ", move_direction)
	else:
		if debug_mode and (abs(distance.x) > 10 or abs(distance.y) > 10):
			print("🎯 Jugador dentro de deadzone - Cámara quieta")

# Función para activar/desactivar debug
func toggle_debug():
	debug_mode = !debug_mode
	print("🔍 Modo debug: ", "Activado" if debug_mode else "Desactivado")

# Función para ajustar la deadzone desde el editor
func set_deadzone_size(new_size: Vector2):
	deadzone_size = new_size
	print("📏 Nueva deadzone: ", deadzone_size)

# Función para ajustar la velocidad de la cámara
func set_camera_speed(new_speed: float):
	camera_speed = new_speed
	print("⚡ Nueva velocidad de cámara: ", camera_speed)

# Función para activar/desactivar movimiento suave
func set_smooth_camera(enabled: bool):
	smooth_camera = enabled
	print("🔄 Movimiento suave: ", "Activado" if enabled else "Desactivado")

# Función para mostrar información actual
func show_info():
	print("=== INFORMACIÓN DE CÁMARA ===")
	print("📏 Deadzone actual: ", deadzone_size)
	print("⚡ Velocidad actual: ", camera_speed)
	print("🔄 Movimiento suave: ", smooth_camera)
	print("🎮 Modo debug: ", debug_mode)
	if player:
		var distance = player.global_position - global_position
		print("📊 Distancia al jugador: ", distance)
		print("📊 ¿Fuera de deadzone X?: ", abs(distance.x) > deadzone_size.x / 2)
		print("📊 ¿Fuera de deadzone Y?: ", abs(distance.y) > deadzone_size.y / 2)
