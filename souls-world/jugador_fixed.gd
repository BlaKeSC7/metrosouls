extends CharacterBody2D

@export var velocidad := 100
@export var velocidad_dash := 300
@export var duracion_dash := 0.3
@export var cooldown_dash := 1.0
@export var duracion_ataque := 0.5
@export var cooldown_ataque := 0.8
@export var rango_ataque := 50.0
@export var vida_maxima := 100

@onready var animacion = $AnimatedSprite2D
@onready var area_interaccion = $AreaInteraccion
@onready var indicador_interaccion = $IndicadorInteraccion
@onready var area_ataque = $AreaAtaque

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
var tiempo_dash_restante = 0.0
var tiempo_cooldown_dash_restante = 0.0

# Variables para ataque
var puede_atacar = true
var esta_atacando = false
var enemigos_en_rango = []
var tiempo_ataque_restante = 0.0
var tiempo_cooldown_ataque_restante = 0.0

# Variables para vida y daño
var vida_actual: int
var esta_recibiendo_danio = false
var tiempo_invulnerabilidad_restante = 0.0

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
	# Actualizar todos los timers
	actualizar_timers(delta)
	
	# Procesar input de combate
	procesar_input_combate()
	
	# Procesar movimiento según el estado
	match estado_actual:
		Estado.IDLE:
			procesar_movimiento()
		Estado.MOVIENDO:
			procesar_movimiento()
		Estado.ATACANDO:
			procesar_ataque()
		Estado.DASH:
			procesar_dash()
	
	# Manejar animaciones
	manejar_animaciones()
	
	# Manejar interacciones
	manejar_interacciones()

func actualizar_timers(delta):
	# Timer de ataque
	if esta_atacando:
		tiempo_ataque_restante -= delta
		if tiempo_ataque_restante <= 0:
			terminar_ataque()
	
	# Timer de cooldown de ataque
	if not puede_atacar:
		tiempo_cooldown_ataque_restante -= delta
		if tiempo_cooldown_ataque_restante <= 0:
			puede_atacar = true
			print("Cooldown de ataque terminado")
	
	# Timer de dash
	if esta_haciendo_dash:
		tiempo_dash_restante -= delta
		if tiempo_dash_restante <= 0:
			terminar_dash()
	
	# Timer de cooldown de dash
	if not puede_hacer_dash:
		tiempo_cooldown_dash_restante -= delta
		if tiempo_cooldown_dash_restante <= 0:
			puede_hacer_dash = true
			print("Cooldown de dash terminado")
	
	# Timer de invulnerabilidad
	if esta_recibiendo_danio:
		tiempo_invulnerabilidad_restante -= delta
		if tiempo_invulnerabilidad_restante <= 0:
			esta_recibiendo_danio = false

func procesar_input_combate():
	# Solo procesar input si no está atacando o haciendo dash
	if esta_atacando or esta_haciendo_dash:
		return
	
	# Procesar ataque
	if Input.is_action_just_pressed("atacar") and puede_atacar:
		iniciar_ataque()
	
	# Procesar dash
	if Input.is_action_just_pressed("dash") and puede_hacer_dash:
		iniciar_dash()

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
	
	# Solo mover si no está atacando o haciendo dash
	if not esta_atacando and not esta_haciendo_dash:
		velocity = direccion * velocidad
		move_and_slide()
		
		# Actualizar estado
		if direccion.length() > 0:
			estado_actual = Estado.MOVIENDO
			ultima_direccion = direccion
		else:
			estado_actual = Estado.IDLE

func iniciar_ataque():
	if not puede_atacar or esta_atacando:
		return
	
	esta_atacando = true
	puede_atacar = false
	estado_actual = Estado.ATACANDO
	tiempo_ataque_restante = duracion_ataque
	tiempo_cooldown_ataque_restante = cooldown_ataque
	
	print("¡Ataque iniciado!")
	
	# Detectar enemigos en rango
	detectar_enemigos_en_rango()

func procesar_ataque():
	# Durante el ataque, el jugador no puede moverse
	velocity = Vector2.ZERO
	move_and_slide()

func terminar_ataque():
	esta_atacando = false
	estado_actual = Estado.IDLE
	print("Ataque terminado")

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
	estado_actual = Estado.DASH
	tiempo_dash_restante = duracion_dash
	tiempo_cooldown_dash_restante = cooldown_dash
	
	# Usar la dirección actual o la última dirección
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
	
	direccion_dash = direccion.normalized()
	
	print("¡Dash iniciado en dirección: ", direccion_dash, "!")

func procesar_dash():
	# Durante el dash, el jugador se mueve rápidamente en la dirección del dash
	velocity = direccion_dash * velocidad_dash
	move_and_slide()

func terminar_dash():
	esta_haciendo_dash = false
	estado_actual = Estado.IDLE
	velocity = Vector2.ZERO  # Detener el movimiento del dash
	print("Dash terminado")

func manejar_animaciones():
	if not animacion:
		return
	
	# Solo cambiar animación si no está atacando o haciendo dash
	if not esta_atacando and not esta_haciendo_dash:
		# Determinar la dirección principal
		var direccion = Vector2.ZERO
		if Input.is_action_pressed("ui_right"):
			direccion.x += 1
		if Input.is_action_pressed("ui_left"):
			direccion.x -= 1
		if Input.is_action_pressed("ui_down"):
			direccion.y += 1
		if Input.is_action_pressed("ui_up"):
			direccion.y -= 1
		
		# Actualizar la última dirección si hay movimiento
		if direccion.length() > 0:
			ultima_direccion = direccion
			reproducir_animacion_movimiento(direccion)
		else:
			# Si no hay movimiento, reproducir animación de idle según la última dirección
			reproducir_animacion_idle(ultima_direccion)
	elif esta_atacando:
		# Animación de ataque
		reproducir_animacion_ataque()
	elif esta_haciendo_dash:
		# Animación de dash
		reproducir_animacion_dash()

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

func reproducir_animacion_ataque():
	# Usar animaciones de movimiento como fallback
	if abs(ultima_direccion.x) > abs(ultima_direccion.y):
		animacion.play("caminar_derecha")
		animacion.flip_h = ultima_direccion.x < 0
	else:
		animacion.flip_h = false
		if ultima_direccion.y > 0:
			animacion.play("caminar_abajo")
		else:
			animacion.play("caminar_arriba")

func reproducir_animacion_dash():
	# Usar animaciones de movimiento pero más rápido
	if abs(direccion_dash.x) > abs(direccion_dash.y):
		animacion.play("caminar_derecha")
		animacion.flip_h = direccion_dash.x < 0
		animacion.speed_scale = 2.0
	else:
		animacion.flip_h = false
		if direccion_dash.y > 0:
			animacion.play("caminar_abajo")
		else:
			animacion.play("caminar_arriba")
		animacion.speed_scale = 2.0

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
	tiempo_invulnerabilidad_restante = 0.5  # 0.5 segundos de invulnerabilidad
	
	print("¡Jugador recibió ", cantidad, " de daño! Vida restante: ", vida_actual)
	
	# Reproducir animación de daño
	if animacion:
		animacion.modulate = Color.RED
	
	# Verificar si murió
	if vida_actual <= 0:
		morir()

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
