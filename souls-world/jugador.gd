extends CharacterBody2D

@export var velocidad := 100
@export var velocidad_dash := 300
@export var duracion_dash := 0.3
@export var cooldown_dash := 1.0
@export var duracion_ataque := 0.5
@export var cooldown_ataque := 0.8
@export var rango_ataque := 50.0

@onready var animacion = $AnimatedSprite2D
@onready var area_interaccion = $AreaInteraccion
@onready var indicador_interaccion = $IndicadorInteraccion
@onready var area_ataque = $AreaAtaque
@onready var timer_dash = $TimerDash
@onready var timer_cooldown_dash = $TimerCooldownDash
@onready var timer_ataque = $TimerAtaque
@onready var timer_cooldown_ataque = $TimerCooldownAtaque

var ultima_direccion = Vector2.DOWN
var objetos_cercanos = []
var objeto_actual = null

# Estados del jugador
enum Estado {IDLE, MOVIENDO, ATACANDO, DASH}
var estado_actual = Estado.IDLE

# Variables para dash
var puede_hacer_dash = true
var esta_haciendo_dash = false
var direccion_dash = Vector2.ZERO
var tiempo_dash = 0.0
var tiempo_cooldown_dash = 0.0

# Variables para ataque
var puede_atacar = true
var esta_atacando = false
var enemigos_en_rango = []
var tiempo_ataque = 0.0
var tiempo_cooldown_ataque = 0.0

# Variables para vida y daño
@export var vida_maxima := 100
var vida_actual: int
var esta_recibiendo_danio = false

func _ready():
	# Inicializar vida
	vida_actual = vida_maxima
	
	# Asegurar que la animación de idle se reproduzca al inicio
	if animacion:
		animacion.play("idle_abajo")
	
	# Conectar señales del área de interacción
	if area_interaccion:
		area_interaccion.body_entered.connect(_on_area_interaccion_body_entered)
		area_interaccion.body_exited.connect(_on_area_interaccion_body_exited)
	
	# Conectar señales del área de ataque
	if area_ataque:
		area_ataque.body_entered.connect(_on_area_ataque_body_entered)
		area_ataque.body_exited.connect(_on_area_ataque_body_exited)

func _physics_process(delta):
	# Actualizar timers manuales
	actualizar_timers(delta)
	
	# Procesar input de combate primero
	procesar_input_combate()
	
	# Procesar movimiento (SIEMPRE permitir movimiento)
	procesar_movimiento()

func actualizar_timers(delta):
	# Actualizar timer de ataque
	if esta_atacando:
		tiempo_ataque += delta
		if tiempo_ataque >= duracion_ataque:
			terminar_ataque()
	
	# Actualizar timer de cooldown de ataque
	if not puede_atacar:
		tiempo_cooldown_ataque += delta
		if tiempo_cooldown_ataque >= cooldown_ataque:
			terminar_cooldown_ataque()
	
	# Actualizar timer de dash
	if esta_haciendo_dash:
		tiempo_dash += delta
		if tiempo_dash >= duracion_dash:
			terminar_dash()
	
	# Actualizar timer de cooldown de dash
	if not puede_hacer_dash:
		tiempo_cooldown_dash += delta
		if tiempo_cooldown_dash >= cooldown_dash:
			terminar_cooldown_dash()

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
	
	# Normaliza para que no corra más rápido en diagonal
	direccion = direccion.normalized()
	
	# Actualizar última dirección si hay movimiento
	if direccion.length() > 0:
		ultima_direccion = direccion
	
	# Calcular velocidad final
	var velocidad_final = velocidad
	
	# Si está haciendo dash, usar velocidad de dash
	if esta_haciendo_dash:
		velocidad_final = velocidad_dash
	
	# Aplicar movimiento (SIEMPRE permitir movimiento)
	if direccion.length() > 0:
		velocity = direccion * velocidad_final
	else:
		velocity = Vector2.ZERO
	
	move_and_slide()
	
	# Actualizar estado
	if direccion.length() > 0:
		estado_actual = Estado.MOVIENDO
	else:
		estado_actual = Estado.IDLE
	
	# Manejar animaciones
	manejar_animaciones()
	
	# Manejar interacciones
	manejar_interacciones()

func procesar_input_combate():
	# Procesar ataque (SIEMPRE permitir)
	if Input.is_action_just_pressed("atacar") and puede_atacar:
		iniciar_ataque()
	
	# Procesar dash (SIEMPRE permitir)
	if Input.is_action_just_pressed("dash") and puede_hacer_dash:
		iniciar_dash()

func iniciar_ataque():
	if not puede_atacar or esta_atacando:
		return
	
	esta_atacando = true
	puede_atacar = false
	tiempo_ataque = 0.0
	tiempo_cooldown_ataque = 0.0
	
	print("⚔️ ¡ATAQUE INICIADO! (moviéndose)")
	
	# Reproducir animación de ataque
	reproducir_animacion_ataque()
	
	# Detectar enemigos en rango
	detectar_enemigos_en_rango()

func procesar_ataque():
	# Esta función ya no se usa, el movimiento se maneja en procesar_movimiento()
	pass

func reproducir_animacion_ataque():
	if not animacion:
		return
	
	# Usar animaciones de movimiento como fallback si no existen las de ataque
	if abs(ultima_direccion.x) > abs(ultima_direccion.y):
		# Ataque horizontal
		if animacion.sprite_frames.has_animation("atacar_derecha"):
			animacion.play("atacar_derecha")
		else:
			animacion.play("caminar_derecha")
		animacion.flip_h = ultima_direccion.x < 0
	else:
		# Ataque vertical
		animacion.flip_h = false
		if ultima_direccion.y > 0:
			if animacion.sprite_frames.has_animation("atacar_abajo"):
				animacion.play("atacar_abajo")
			else:
				animacion.play("caminar_abajo")
		else:
			if animacion.sprite_frames.has_animation("atacar_arriba"):
				animacion.play("atacar_arriba")
			else:
				animacion.play("caminar_arriba")

func detectar_enemigos_en_rango():
	enemigos_en_rango.clear()
	
	# Buscar enemigos en el área de ataque
	if area_ataque:
		var cuerpos = area_ataque.get_overlapping_bodies()
		for cuerpo in cuerpos:
			if cuerpo.has_method("recibir_danio"):
				enemigos_en_rango.append(cuerpo)
				print("Enemigo detectado en rango: ", cuerpo.name)
	
	# Aplicar daño a enemigos en rango
	for enemigo in enemigos_en_rango:
		enemigo.recibir_danio(10)  # 10 puntos de daño
		print("¡Daño aplicado a: ", enemigo.name, "!")

func iniciar_dash():
	if not puede_hacer_dash or esta_haciendo_dash:
		return
	
	esta_haciendo_dash = true
	puede_hacer_dash = false
	tiempo_dash = 0.0
	tiempo_cooldown_dash = 0.0
	
	print("💨 ¡DASH INICIADO! (moviéndose)")
	
	# Reproducir animación de dash
	reproducir_animacion_dash()

func procesar_dash():
	# Esta función ya no se usa, el movimiento se maneja en procesar_movimiento()
	pass

func reproducir_animacion_dash():
	if not animacion:
		return
	
	# Usar la animación de movimiento pero más rápida
	if abs(ultima_direccion.x) > abs(ultima_direccion.y):
		animacion.play("caminar_derecha")
		animacion.flip_h = ultima_direccion.x < 0
		animacion.speed_scale = 2.0  # Hacer la animación más rápida
	else:
		animacion.flip_h = false
		if ultima_direccion.y > 0:
			animacion.play("caminar_abajo")
		else:
			animacion.play("caminar_arriba")
		animacion.speed_scale = 2.0

# Funciones para terminar acciones
func terminar_ataque():
	esta_atacando = false
	if animacion:
		animacion.speed_scale = 1.0  # Restaurar velocidad normal
	print("⚔️ ¡ATAQUE TERMINADO!")

func terminar_cooldown_ataque():
	puede_atacar = true
	print("Cooldown de ataque terminado")

func terminar_dash():
	esta_haciendo_dash = false
	if animacion:
		animacion.speed_scale = 1.0  # Restaurar velocidad normal
	print("💨 ¡DASH TERMINADO!")

func terminar_cooldown_dash():
	puede_hacer_dash = true
	print("Cooldown de dash terminado")

# Señales del área de ataque
func _on_area_ataque_body_entered(body):
	if body.has_method("recibir_danio"):
		if not enemigos_en_rango.has(body):
			enemigos_en_rango.append(body)
			print("Enemigo entró al área de ataque: ", body.name)

func _on_area_ataque_body_exited(body):
	if enemigos_en_rango.has(body):
		enemigos_en_rango.erase(body)
		print("Enemigo salió del área de ataque: ", body.name)

func manejar_animaciones():
	if not animacion:
		return
	
	# Manejar animaciones según el estado
	if esta_atacando:
		reproducir_animacion_ataque()
	elif esta_haciendo_dash:
		reproducir_animacion_dash()
	elif velocity.length() > 0:
		reproducir_animacion_movimiento(velocity.normalized())
	else:
		# Si no hay movimiento, reproducir animación de idle según la última dirección
		reproducir_animacion_idle(ultima_direccion)

func reproducir_animacion_movimiento(direccion: Vector2):
	# Determinar la dirección principal
	if abs(direccion.x) > abs(direccion.y):
		# Movimiento horizontal
		animacion.play("caminar_derecha")
		# Voltear solo cuando va hacia la izquierda
		animacion.flip_h = direccion.x < 0
	else:
		# Movimiento vertical
		animacion.flip_h = false  # Resetear flip para movimiento vertical
		if direccion.y > 0:
			animacion.play("caminar_abajo")
		else:
			animacion.play("caminar_arriba")

func reproducir_animacion_idle(direccion: Vector2):
	# Determinar la dirección principal para idle
	if abs(direccion.x) > abs(direccion.y):
		# Idle horizontal
		animacion.play("idle_derecha")
		# Voltear solo cuando mira hacia la izquierda
		animacion.flip_h = direccion.x < 0
	else:
		# Idle vertical
		animacion.flip_h = false  # Resetear flip para idle vertical
		if direccion.y > 0:
			animacion.play("idle_abajo")
		else:
			animacion.play("idle_arriba")

func manejar_interacciones():
	# Detectar si se presiona la tecla E
	if Input.is_action_just_pressed("interactuar"):
		if objeto_actual:
			interactuar_con_objeto(objeto_actual)

func _on_area_interaccion_body_entered(body):
	if body.has_method("es_interactuable"):
		objetos_cercanos.append(body)
		actualizar_objeto_actual()

func _on_area_interaccion_body_exited(body):
	if body in objetos_cercanos:
		objetos_cercanos.erase(body)
		actualizar_objeto_actual()

func actualizar_objeto_actual():
	# Encontrar el objeto más cercano al jugador
	var distancia_minima = INF
	objeto_actual = null
	
	for objeto in objetos_cercanos:
		var distancia = global_position.distance_to(objeto.global_position)
		if distancia < distancia_minima:
			distancia_minima = distancia
			objeto_actual = objeto
	
	# Mostrar indicador de interacción si hay objeto cercano
	if objeto_actual:
		mostrar_indicador_interaccion()
	else:
		ocultar_indicador_interaccion()

func mostrar_indicador_interaccion():
	# Mostrar el indicador visual
	if indicador_interaccion and indicador_interaccion.has_method("actualizar_icono"):
		indicador_interaccion.actualizar_icono(objeto_actual)
		# Opcional: mostrar texto con el nombre del objeto
		print("Presiona E para interactuar con: ", objeto_actual.name)

func ocultar_indicador_interaccion():
	# Ocultar el indicador visual
	if indicador_interaccion and indicador_interaccion.has_method("ocultar"):
		indicador_interaccion.ocultar()

func interactuar_con_objeto(objeto):
	if objeto.has_method("interactuar"):
		objeto.interactuar()
	else:
		print("El objeto no tiene método de interacción")

func recibir_danio(cantidad: int):
	if esta_recibiendo_danio:
		return
	
	esta_recibiendo_danio = true
	vida_actual -= cantidad
	
	print("¡Jugador recibió ", cantidad, " de daño! Vida restante: ", vida_actual)
	
	# Reproducir animación de daño
	if animacion:
		animacion.modulate = Color.RED
		await get_tree().create_timer(0.2).timeout
		animacion.modulate = Color.WHITE
	
	# Verificar si murió
	if vida_actual <= 0:
		morir()
	else:
		# Permitir recibir daño nuevamente después de un tiempo
		await get_tree().create_timer(0.5).timeout
		esta_recibiendo_danio = false

func morir():
	print("¡Jugador derrotado!")
	# Aquí puedes agregar lógica de game over
	# Por ejemplo, reiniciar la escena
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
		print("Velocidad actual:", velocity)
		print("Última dirección:", ultima_direccion)
		print("Estado actual:", estado_actual)
		print("==================")
