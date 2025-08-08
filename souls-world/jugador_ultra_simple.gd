extends CharacterBody2D

@export var velocidad := 100
@export var velocidad_dash := 300
@export var duracion_dash := 0.3
@export var cooldown_dash := 1.0
@export var duracion_ataque := 0.5
@export var cooldown_ataque := 0.8
@export var vida_maxima := 100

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

# Vida
var vida_actual: int

func _ready():
	vida_actual = vida_maxima
	if animacion:
		animacion.play("idle_abajo")

func _physics_process(delta):
	# Actualizar timers
	actualizar_timers(delta)
	
	# Procesar input
	procesar_input(delta)
	
	# Manejar animaciones
	manejar_animaciones()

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
			print("Puedes atacar de nuevo")
	
	# Timer de cooldown de dash
	if not puede_hacer_dash:
		tiempo_cooldown_dash -= delta
		if tiempo_cooldown_dash <= 0:
			puede_hacer_dash = true
			print("Puedes hacer dash de nuevo")

func procesar_input(delta):
	# Solo procesar input si no está atacando o haciendo dash
	if esta_atacando or esta_haciendo_dash:
		return
	
	# Procesar ataque
	if Input.is_action_just_pressed("atacar") and puede_atacar:
		iniciar_ataque()
		return  # Salir para no procesar movimiento
	
	# Procesar dash
	if Input.is_action_just_pressed("dash") and puede_hacer_dash:
		iniciar_dash()
		return  # Salir para no procesar movimiento
	
	# Procesar movimiento normal
	procesar_movimiento()

func procesar_movimiento():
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
	
	if direccion.length() > 0:
		velocity = direccion * velocidad
		ultima_direccion = direccion
	else:
		velocity = Vector2.ZERO
	
	move_and_slide()

func iniciar_ataque():
	print("¡ATAQUE INICIADO!")
	esta_atacando = true
	puede_atacar = false
	tiempo_ataque = duracion_ataque
	tiempo_cooldown_ataque = cooldown_ataque
	
	# Detener movimiento
	velocity = Vector2.ZERO
	
	# Detectar enemigos
	detectar_enemigos()

func terminar_ataque():
	print("¡ATAQUE TERMINADO!")
	esta_atacando = false
	velocity = Vector2.ZERO

func iniciar_dash():
	print("¡DASH INICIADO!")
	esta_haciendo_dash = true
	puede_hacer_dash = false
	tiempo_dash = duracion_dash
	tiempo_cooldown_dash = cooldown_dash
	
	# Usar dirección actual o última dirección
	var direccion = Vector2.ZERO
	if Input.is_action_pressed("ui_right"):
		direccion.x += 1
	if Input.is_action_pressed("ui_left"):
		direccion.x -= 1
	if Input.is_action_pressed("ui_down"):
		direccion.y += 1
	if Input.is_action_pressed("ui_up"):
		direccion.y -= 1
	
	if direccion.length() == 0:
		direccion = ultima_direccion
	
	velocity = direccion.normalized() * velocidad_dash

func terminar_dash():
	print("¡DASH TERMINADO!")
	esta_haciendo_dash = false
	velocity = Vector2.ZERO  # Detener completamente

func detectar_enemigos():
	if not area_ataque:
		return
	
	var enemigos = area_ataque.get_overlapping_bodies()
	for enemigo in enemigos:
		if enemigo.has_method("recibir_danio"):
			enemigo.recibir_danio(10)
			print("¡Daño aplicado a: ", enemigo.name, "!")

func manejar_animaciones():
	if not animacion:
		return
	
	# Restaurar velocidad normal
	animacion.speed_scale = 1.0
	
	if esta_atacando:
		# Animación de ataque
		if abs(ultima_direccion.x) > abs(ultima_direccion.y):
			animacion.play("caminar_derecha")
			animacion.flip_h = ultima_direccion.x < 0
		else:
			animacion.flip_h = false
			if ultima_direccion.y > 0:
				animacion.play("caminar_abajo")
			else:
				animacion.play("caminar_arriba")
	
	elif esta_haciendo_dash:
		# Animación de dash (más rápida)
		if abs(velocity.x) > abs(velocity.y):
			animacion.play("caminar_derecha")
			animacion.flip_h = velocity.x < 0
		else:
			animacion.flip_h = false
			if velocity.y > 0:
				animacion.play("caminar_abajo")
			else:
				animacion.play("caminar_arriba")
		animacion.speed_scale = 2.0
	
	else:
		# Animación normal
		if velocity.length() > 0:
			if abs(velocity.x) > abs(velocity.y):
				animacion.play("caminar_derecha")
				animacion.flip_h = velocity.x < 0
			else:
				animacion.flip_h = false
				if velocity.y > 0:
					animacion.play("caminar_abajo")
				else:
					animacion.play("caminar_arriba")
		else:
			# Idle
			if abs(ultima_direccion.x) > abs(ultima_direccion.y):
				animacion.play("idle_derecha")
				animacion.flip_h = ultima_direccion.x < 0
			else:
				animacion.flip_h = false
				if ultima_direccion.y > 0:
					animacion.play("idle_abajo")
				else:
					animacion.play("idle_arriba")

func recibir_danio(cantidad: int):
	vida_actual -= cantidad
	print("¡Daño recibido! Vida: ", vida_actual)
	
	if animacion:
		animacion.modulate = Color.RED
		await get_tree().create_timer(0.2).timeout
		animacion.modulate = Color.WHITE
	
	if vida_actual <= 0:
		print("¡Jugador derrotado!")
		get_tree().reload_current_scene()

func obtener_vida():
	return {
		"actual": vida_actual,
		"maxima": vida_maxima,
		"porcentaje": float(vida_actual) / float(vida_maxima) * 100.0
	}
