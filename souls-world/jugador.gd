extends CharacterBody2D

# =============================================================================
# CONFIGURACIÓN DEL PERSONAJE
# =============================================================================
@export var velocidad_movimiento := 150.0
@export var duracion_ataque_melee := 0.2
@export var duracion_ataque_distancia := 0.1
@export var cooldown_ataque := 0.3
@export var velocidad_proyectil := 300.0
@export var distancia_arma := 20.0

# =============================================================================
# NODOS REFERENCIADOS
# =============================================================================
@onready var sprite_animado = $AnimatedSprite2D
@onready var arma = $Arma
@onready var sprite_arma = $Arma/AnimatedSprite2D
@onready var punto_disparo = $Arma/PuntoDisparo

# =============================================================================
# VARIABLES DE ESTADO
# =============================================================================
enum Direccion { ABAJO, IZQUIERDA, ARRIBA, DERECHA }
enum TipoArma { MELEE, DISTANCIA }

var direccion_actual = Direccion.ABAJO
var esta_atacando = false
var timer_cooldown_ataque = 0.0
var tipo_arma_actual = TipoArma.MELEE
var vector_movimiento = Vector2.ZERO

# =============================================================================
# FUNCIÓN DE INICIALIZACIÓN
# =============================================================================
func _ready():
	# Verificar que los nodos necesarios existen
	verificar_nodos_requeridos()
	
	# Configurar el arma inicialmente
	configurar_arma_inicial()
	
	# Mostrar instrucciones
	mostrar_instrucciones()

# =============================================================================
# VERIFICACIÓN DE NODOS
# =============================================================================
func verificar_nodos_requeridos():
	if not sprite_animado:

		return
	
	if not arma:

		print("   Crea un nodo Node2D llamado 'Arma' como hijo del jugador")
		return
	
	if not sprite_arma:

		print("   Crea un nodo AnimatedSprite2D llamado 'AnimatedSprite2D' como hijo del Arma")
		return
	
	if not punto_disparo:

		print("   Crea un nodo Marker2D llamado 'PuntoDisparo' como hijo del Arma")
		return
	


# =============================================================================
# CONFIGURACIÓN INICIAL DEL ARMA
# =============================================================================
func configurar_arma_inicial():
	# Verificar que el arma existe antes de configurarla
	if not arma:
		print("⚠️ No se puede configurar el arma: nodo no encontrado")
		return
	
	# Posicionar el arma al lado derecho del personaje por defecto
	arma.position = Vector2(distancia_arma, 0)
	
	# Configurar Z-index fijo (mismo que el personaje)
	arma.z_index = 1

# =============================================================================
# MOSTRAR INSTRUCCIONES
# =============================================================================
func mostrar_instrucciones():

	print("   WASD - Movimiento del personaje")
	print("   Mouse - Apuntar el arma")
	print("   Click Izquierdo - Disparar/Atacar")
	print("   R - Cambiar tipo de arma (Melee/Distancia)")
	print("   El personaje y el arma se voltean según la dirección del mouse")
	print("   Las animaciones de ataque son del arma, no del personaje")
	print("   Solo se usan animaciones de derecha con flip horizontal")
	print("   El arma se mueve físicamente al lado del mouse y se voltea según la dirección")
	print("   Usa 'distancia_arma' para ajustar qué tan lejos está el arma del personaje")
	print("   El arma siempre está visible (Z-index fijo)")

# =============================================================================
# BUCLE PRINCIPAL DE FÍSICA
# =============================================================================
func _physics_process(delta):
	# Actualizar timers
	actualizar_timers(delta)
	
	# Procesar entrada de movimiento
	procesar_movimiento()
	
	# Aplicar movimiento
	move_and_slide()
	
	# Actualizar dirección y animaciones
	actualizar_direccion_y_animacion()
	
	# Actualizar rotación del arma hacia el mouse (Soul Knight style)
	actualizar_rotacion_arma()
	


# =============================================================================
# ACTUALIZACIÓN DE TIMERS
# =============================================================================
func actualizar_timers(delta):
	if timer_cooldown_ataque > 0:
		timer_cooldown_ataque -= delta

# =============================================================================
# PROCESAMIENTO DE MOVIMIENTO
# =============================================================================
func procesar_movimiento():
	# Obtener entrada de movimiento (WASD)
	vector_movimiento = Vector2.ZERO
	vector_movimiento.x = Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left")
	vector_movimiento.y = Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")
	
	# Normalizar para movimiento consistente en diagonales
	if vector_movimiento.length() > 0:
		vector_movimiento = vector_movimiento.normalized()
		velocity = vector_movimiento * velocidad_movimiento
	else:
		velocity = Vector2.ZERO

# =============================================================================
# ACTUALIZACIÓN DE DIRECCIÓN Y ANIMACIÓN
# =============================================================================
func actualizar_direccion_y_animacion():
	# Actualizar dirección basada en la posición del mouse, no del movimiento
	determinar_direccion_segun_mouse()
	
	# Reproducir animación correspondiente
	reproducir_animacion_correspondiente()

# =============================================================================
# DETERMINACIÓN DE DIRECCIÓN SEGÚN MOUSE
# =============================================================================
func determinar_direccion_segun_mouse():
	# Obtener posición del mouse en el mundo
	var posicion_mouse = get_global_mouse_position()
	var posicion_personaje = global_position
	
	# Calcular dirección hacia el mouse
	var direccion_mouse = (posicion_mouse - posicion_personaje).normalized()
	
	# Determinar la dirección principal basada en la posición del mouse
	if abs(direccion_mouse.x) > abs(direccion_mouse.y):
		# Dirección horizontal
		if direccion_mouse.x > 0:
			direccion_actual = Direccion.DERECHA
		else:
			direccion_actual = Direccion.IZQUIERDA
	else:
		# Dirección vertical
		if direccion_mouse.y > 0:
			direccion_actual = Direccion.ABAJO
		else:
			direccion_actual = Direccion.ARRIBA

# =============================================================================
# REPRODUCCIÓN DE ANIMACIONES DEL PERSONAJE
# =============================================================================
func reproducir_animacion_correspondiente():
	# Verificar que el sprite animado existe
	if not sprite_animado:
		return
	
	var nombre_animacion = ""
	
	# En Soul Knight, el personaje mantiene sus animaciones de movimiento normales
	# incluso durante el ataque, ya que las animaciones de ataque son del arma
	nombre_animacion = obtener_animacion_movimiento()
	
	# Reproducir la animación si existe
	if sprite_animado.sprite_frames and nombre_animacion in sprite_animado.sprite_frames.get_animation_names():
		sprite_animado.play(nombre_animacion)
	else:
		# Fallback a animaciones básicas
		reproducir_animacion_fallback()

# =============================================================================
# REPRODUCIR ANIMACIÓN DE ATAQUE DEL ARMA
# =============================================================================
func reproducir_animacion_ataque_arma(nombre_animacion: String):
	# Verificar que el sprite del arma existe
	if not sprite_arma:
		return
	
	# Reproducir la animación de ataque del arma
	if sprite_arma.sprite_frames and nombre_animacion in sprite_arma.sprite_frames.get_animation_names():
		sprite_arma.play(nombre_animacion)
	else:
		# Fallback a animación básica
		if sprite_arma.sprite_frames and "ataque" in sprite_arma.sprite_frames.get_animation_names():
			sprite_arma.play("ataque")

# =============================================================================
# OBTENER ANIMACIÓN DE MOVIMIENTO (Soul Knight Style)
# =============================================================================
func obtener_animacion_movimiento():
	var base_animacion = ""
	var flip_horizontal = false
	
	# Determinar si está moviéndose o en idle
	if vector_movimiento.length() > 0:
		base_animacion = "caminar_"
	else:
		base_animacion = "idle_"
	
	# En Soul Knight solo hay animaciones de derecha e izquierda
	# Se usa flip horizontal para las direcciones opuestas
	match direccion_actual:
		Direccion.ABAJO:
			# Para abajo, usar animación de derecha sin flip
			base_animacion += "derecha"
		Direccion.IZQUIERDA:
			# Para izquierda, usar animación de derecha con flip
			base_animacion += "derecha"
			flip_horizontal = true
		Direccion.ARRIBA:
			# Para arriba, usar animación de derecha sin flip
			base_animacion += "derecha"
		Direccion.DERECHA:
			# Para derecha, usar animación de derecha sin flip
			base_animacion += "derecha"
		_:
			base_animacion += "derecha"
	
	# El flip del personaje ahora se maneja en actualizar_rotacion_arma()
	# para que esté sincronizado con la dirección del mouse
	
	return base_animacion

# =============================================================================
# ANIMACIÓN FALLBACK DEL PERSONAJE (Soul Knight Style)
# =============================================================================
func reproducir_animacion_fallback():
	# Verificar que el sprite animado existe
	if not sprite_animado or not sprite_animado.sprite_frames:
		return
	
	# En Soul Knight, el personaje solo tiene animaciones básicas
	# Las animaciones de ataque son del arma
	if vector_movimiento.length() > 0:
		if "caminar_derecha" in sprite_animado.sprite_frames.get_animation_names():
			sprite_animado.play("caminar_derecha")
		elif "caminar" in sprite_animado.sprite_frames.get_animation_names():
			sprite_animado.play("caminar")
	else:
		if "idle_derecha" in sprite_animado.sprite_frames.get_animation_names():
			sprite_animado.play("idle_derecha")
		elif "idle" in sprite_animado.sprite_frames.get_animation_names():
			sprite_animado.play("idle")

# =============================================================================
# ACTUALIZACIÓN DE ROTACIÓN DEL ARMA (Órbita Unilateral Mejorada)
# =============================================================================
func actualizar_rotacion_arma():
	# Verificar que el arma existe
	if not arma:
		return
	
	# Obtener posición del mouse en el mundo
	var posicion_mouse = get_global_mouse_position()
	var posicion_personaje = global_position
	
	# Calcular dirección hacia el mouse
	var direccion_mouse = (posicion_mouse - posicion_personaje).normalized()
	
	# Calcular ángulo de rotación
	var angulo = atan2(direccion_mouse.y, direccion_mouse.x)
	var angulo_grados = rad_to_deg(angulo)
	
	# Determinar si el mouse está en el lado izquierdo
	var mouse_lado_izquierdo = angulo_grados > 90 or angulo_grados < -90
	
	# Mover el arma al lado correspondiente usando la distancia configurable
	if mouse_lado_izquierdo:
		# Si el mouse está a la izquierda, mover el arma al lado izquierdo
		arma.position.x = -distancia_arma
	else:
		# Si el mouse está a la derecha, mover el arma al lado derecho
		arma.position.x = distancia_arma
	
	# Aplicar flip vertical al sprite del arma según la dirección del mouse
	if sprite_arma:
		var flip_v_anterior = sprite_arma.flip_v
		sprite_arma.flip_v = mouse_lado_izquierdo
		sprite_arma.flip_h = false  # Mantener horizontal normal
		
		
	else:
		# Si no hay sprite del arma, aplicar flip al arma directamente
		var flip_v_anterior = arma.flip_v
		arma.flip_v = mouse_lado_izquierdo
		arma.flip_h = false
	
	# Mantener la rotación normal (sin reflejar)
	# El flip_h del sprite se encarga de voltear visualmente
	arma.rotation = angulo
	
	# Asegurar que el arma esté al lado del personaje
	arma.position.y = 0
	
	# Aplicar flip horizontal al personaje también
	if sprite_animado:
		var flip_personaje_anterior = sprite_animado.flip_h
		sprite_animado.flip_h = mouse_lado_izquierdo
		
		# Debug: mostrar cuando se aplica flip al personaje (solo si cambió)
		if flip_personaje_anterior != sprite_animado.flip_h:
			if mouse_lado_izquierdo:
				print("🔄 FLIP PERSONAJE: Mirando hacia la izquierda")
			else:
				print("➡️ FLIP PERSONAJE: Mirando hacia la derecha")
	
	# Mostrar información de debug (opcional)
	if Engine.is_editor_hint():
		queue_redraw()  # Redibujar la línea de dirección





# =============================================================================
# PROCESAMIENTO DE ENTRADA
# =============================================================================
func _input(event):
	# Click izquierdo para atacar
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			iniciar_ataque()
	
	# Tecla R para cambiar tipo de arma
	elif event is InputEventKey:
		if event.keycode == KEY_R and event.pressed:
			cambiar_tipo_arma()


# =============================================================================
# INICIAR ATAQUE
# =============================================================================
func iniciar_ataque():
	# Verificar si puede atacar
	if esta_atacando or timer_cooldown_ataque > 0:
		return
	
	# Iniciar ataque según el tipo de arma
	if tipo_arma_actual == TipoArma.MELEE:
		iniciar_ataque_melee()
	else:
		iniciar_ataque_distancia()

# =============================================================================
# ATAQUE MELEE
# =============================================================================
func iniciar_ataque_melee():
	esta_atacando = true
	timer_cooldown_ataque = cooldown_ataque
	
	# Verificar que el arma existe
	if not arma:
		print("⚠️ No se puede realizar ataque melee: arma no encontrada")
		esta_atacando = false
		return
	
	# Verificar que el sprite del arma existe
	if not sprite_arma:
		print("⚠️ No se puede realizar ataque melee: sprite del arma no encontrado")
		esta_atacando = false
		return
	
	# Obtener dirección del mouse para la animación
	var direccion_mouse = (get_global_mouse_position() - global_position).normalized()
	var angulo_ataque = atan2(direccion_mouse.y, direccion_mouse.x)
	
	# Reproducir animación de ataque del arma
	reproducir_animacion_ataque_arma("Espada_ataque")
	
	# Terminar ataque después de la duración
	await get_tree().create_timer(duracion_ataque_melee).timeout
	esta_atacando = false
	


# =============================================================================
# ATAQUE A DISTANCIA
# =============================================================================
func iniciar_ataque_distancia():
	esta_atacando = true
	timer_cooldown_ataque = cooldown_ataque
	
	# Verificar que el sprite del arma existe
	if not sprite_arma:
		print("⚠️ No se puede realizar ataque a distancia: sprite del arma no encontrado")
		esta_atacando = false
		return
	
	# Verificar que el punto de disparo existe
	if not punto_disparo:
		print("⚠️ No se puede realizar ataque a distancia: punto de disparo no encontrado")
		esta_atacando = false
		return
	
	# Obtener dirección del mouse
	var direccion_mouse = (get_global_mouse_position() - global_position).normalized()
	
	# Reproducir animación de ataque del arma
	reproducir_animacion_ataque_arma("Espada_ataque")
	
	# Crear proyectil
	crear_proyectil(direccion_mouse)
	
	# Terminar ataque después de la duración
	await get_tree().create_timer(duracion_ataque_distancia).timeout
	esta_atacando = false
	


# =============================================================================
# CREAR PROYECTIL (Soul Knight Style)
# =============================================================================
func crear_proyectil(direccion: Vector2):
	# Verificar que el punto de disparo existe
	if not punto_disparo:
		print("⚠️ No se puede crear proyectil: punto de disparo no encontrado")
		return
	
	# Crear nodo del proyectil
	var proyectil = Node2D.new()
	proyectil.name = "Proyectil"
	
	# Agregar sprite al proyectil (como Soul Knight)
	var sprite_proyectil = Sprite2D.new()
	# Aquí puedes asignar una textura al proyectil
	# sprite_proyectil.texture = preload("res://ruta/a/tu/textura_proyectil.png")
	sprite_proyectil.modulate = Color.YELLOW  # Color temporal
	proyectil.add_child(sprite_proyectil)
	
	# Agregar área de colisión
	var area_colision = Area2D.new()
	var colision_shape = CollisionShape2D.new()
	var shape = CircleShape2D.new()
	shape.radius = 4.0
	colision_shape.shape = shape
	area_colision.add_child(colision_shape)
	proyectil.add_child(area_colision)
	
	# Posicionar proyectil en el punto de disparo
	proyectil.global_position = punto_disparo.global_position
	
	# Agregar al escena
	get_parent().add_child(proyectil)
	
	# Aplicar velocidad al proyectil (como Soul Knight)
	var velocidad_proyectil = direccion * velocidad_proyectil
	
	# Crear tween para el movimiento del proyectil
	var tween = create_tween()
	tween.tween_property(proyectil, "position", proyectil.position + velocidad_proyectil * 2.0, 2.0)
	tween.tween_callback(proyectil.queue_free)  # Eliminar proyectil después de 2 segundos
	
	# Configurar señal de colisión (opcional)
	area_colision.body_entered.connect(func(body): 
		if body != self:  # No colisionar con el jugador
			proyectil.queue_free()
	)
	


# =============================================================================
# CAMBIAR TIPO DE ARMA
# =============================================================================
func cambiar_tipo_arma():
	if tipo_arma_actual == TipoArma.MELEE:
		tipo_arma_actual = TipoArma.DISTANCIA

	else:
		tipo_arma_actual = TipoArma.MELEE
