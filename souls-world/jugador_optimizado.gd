extends CharacterBody2D

@export var velocidad := 100
@export var velocidad_dash := 300
@export var duracion_dash := 0.3
@export var cooldown_dash := 1.0
@export var duracion_ataque := 0.5
@export var cooldown_ataque := 0.8
@export var vida_maxima := 100

# Buscar automáticamente el sprite (Sprite2D o AnimatedSprite2D)
@onready var sprite = $Sprite2D
@onready var animacion = $AnimatedSprite2D
@onready var area_ataque = $AreaAtaque

var ultima_direccion = Vector2.DOWN

# Variables simples para controlar estados
var puede_atacar = true
var puede_hacer_dash = true
var esta_atacando = false
var esta_haciendo_dash = false

# Timers simples
var tiempo_ataque = 0.0
var tiempo_dash = 0.0
var tiempo_cooldown_ataque = 0.0
var tiempo_cooldown_dash = 0.0

# Dirección del dash para mantenerla durante el dash
var direccion_dash = Vector2.ZERO

# Vida
var vida_actual: int

func _ready():
	vida_actual = vida_maxima
	
	# Buscar automáticamente el sprite correcto
	if not sprite and animacion:
		sprite = animacion
		print("✅ Usando AnimatedSprite2D")
	elif sprite:
		print("✅ Usando Sprite2D")
	else:
		print("⚠️ No se encontró sprite")
	
	print("🎮 Jugador inicializado - Listo para atacar y hacer dash")

func _physics_process(delta):
	# Actualizar timers
	actualizar_timers(delta)
	
	# Procesar input (SIEMPRE permitir input)
	procesar_input(delta)
	
	# Procesar movimiento (SIEMPRE permitir movimiento)
	procesar_movimiento(delta)
	
	# Manejar sprite
	manejar_sprite()

func actualizar_timers(delta):
	# Timer de ataque
	if esta_atacando:
		tiempo_ataque -= delta
		if tiempo_ataque <= 0:
			terminar_ataque()
	
	# Timer de dash
	if esta_haciendo_dash:
		tiempo_dash -= delta
		if tiempo_dash <= 0:
			terminar_dash()
	
	# Timer de cooldown de ataque
	if not puede_atacar:
		tiempo_cooldown_ataque -= delta
		if tiempo_cooldown_ataque <= 0:
			puede_atacar = true
			print("✅ Puedes atacar de nuevo")
	
	# Timer de cooldown de dash
	if not puede_hacer_dash:
		tiempo_cooldown_dash -= delta
		if tiempo_cooldown_dash <= 0:
			puede_hacer_dash = true
			print("✅ Puedes hacer dash de nuevo")

func procesar_input(delta):
	# Procesar ataque (SIEMPRE permitir)
	if Input.is_action_just_pressed("atacar") and puede_atacar:
		iniciar_ataque()
	
	# Procesar dash (SIEMPRE permitir)
	if Input.is_action_just_pressed("dash") and puede_hacer_dash:
		iniciar_dash()

func procesar_movimiento(delta):
	# Obtener dirección de input
	var direccion = Vector2.ZERO
	
	if Input.is_action_pressed("ui_right"):
		direccion.x += 1
	if Input.is_action_pressed("ui_left"):
		direccion.x -= 1
	if Input.is_action_pressed("ui_down"):
		direccion.y += 1
	if Input.is_action_pressed("ui_up"):
		direccion.y -= 1
	
	direccion = direccion.normalized()
	
	# Actualizar última dirección si hay movimiento
	if direccion.length() > 0:
		ultima_direccion = direccion
	
	# Procesar dash si está activo
	if esta_haciendo_dash:
		procesar_dash()
		return
	
	# Procesar movimiento normal
	if direccion.length() > 0:
		velocity = direccion * velocidad
	else:
		velocity = Vector2.ZERO
	
	move_and_slide()

func procesar_dash():
	# Durante el dash, usar la dirección guardada
	velocity = direccion_dash * velocidad_dash
	move_and_slide()

func iniciar_ataque():
	print("⚔️ ¡ATAQUE INICIADO!")
	esta_atacando = true
	puede_atacar = false
	tiempo_ataque = duracion_ataque
	tiempo_cooldown_ataque = cooldown_ataque
	
	# Cambiar color para indicar ataque
	if sprite:
		sprite.modulate = Color.RED
	
	# Detectar enemigos
	detectar_enemigos()

func terminar_ataque():
	print("⚔️ ¡ATAQUE TERMINADO!")
	esta_atacando = false
	
	# Restaurar color
	if sprite:
		sprite.modulate = Color.WHITE

func iniciar_dash():
	print("💨 ¡DASH INICIADO!")
	esta_haciendo_dash = true
	puede_hacer_dash = false
	tiempo_dash = duracion_dash
	tiempo_cooldown_dash = cooldown_dash
	
	# Guardar la dirección actual para el dash
	var direccion = Vector2.ZERO
	if Input.is_action_pressed("ui_right"):
		direccion.x += 1
	if Input.is_action_pressed("ui_left"):
		direccion.x -= 1
	if Input.is_action_pressed("ui_down"):
		direccion.y += 1
	if Input.is_action_pressed("ui_up"):
		direccion.y -= 1
	
	# Si no hay dirección, usar la última
	if direccion.length() == 0:
		direccion = ultima_direccion
	
	direccion_dash = direccion.normalized()
	
	# Cambiar color para indicar dash
	if sprite:
		sprite.modulate = Color.CYAN

func terminar_dash():
	print("💨 ¡DASH TERMINADO!")
	esta_haciendo_dash = false
	velocity = Vector2.ZERO  # Detener completamente
	
	# Restaurar color
	if sprite:
		sprite.modulate = Color.WHITE

func detectar_enemigos():
	if not area_ataque:
		print("⚠️ No hay área de ataque configurada")
		return
	
	var enemigos = area_ataque.get_overlapping_bodies()
	if enemigos.size() == 0:
		print("💭 No hay enemigos en rango")
		return
	
	for enemigo in enemigos:
		if enemigo.has_method("recibir_danio"):
			enemigo.recibir_danio(10)
			print("💥 ¡Daño aplicado a: ", enemigo.name, "!")
		else:
			print("⚠️ ", enemigo.name, " no tiene método recibir_danio")

func manejar_sprite():
	if not sprite:
		return
	
	# Manejar flip horizontal basado en dirección
	if ultima_direccion.x < 0:
		sprite.flip_h = true
	elif ultima_direccion.x > 0:
		sprite.flip_h = false

func recibir_danio(cantidad: int):
	vida_actual -= cantidad
	print("💔 ¡Daño recibido! Vida: ", vida_actual)
	
	if sprite:
		sprite.modulate = Color.RED
		await get_tree().create_timer(0.2).timeout
		sprite.modulate = Color.WHITE
	
	if vida_actual <= 0:
		print("💀 ¡Jugador derrotado!")
		get_tree().reload_current_scene()

func obtener_vida():
	return {
		"actual": vida_actual,
		"maxima": vida_maxima,
		"porcentaje": float(vida_actual) / float(vida_maxima) * 100.0
	}

# Función para debug
func _input(event):
	if event.is_action_pressed("ui_accept"):  # Tecla Enter
		print("=== DEBUG INFO ===")
		print("Puede atacar:", puede_atacar)
		print("Puede hacer dash:", puede_hacer_dash)
		print("Esta atacando:", esta_atacando)
		print("Esta haciendo dash:", esta_haciendo_dash)
		print("Tiempo ataque:", tiempo_ataque)
		print("Tiempo dash:", tiempo_dash)
		print("Vida:", vida_actual)
		print("Posición:", global_position)
		print("Sprite encontrado:", sprite != null)
		print("Dirección dash:", direccion_dash)
		print("==================")
