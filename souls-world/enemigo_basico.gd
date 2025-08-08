extends CharacterBody2D

@export var velocidad := 50
@export var vida_maxima := 30
@export var danio_contacto := 5

@onready var animacion = $AnimatedSprite2D
@onready var area_deteccion = $AreaDeteccion
@onready var area_ataque = $AreaAtaque

var vida_actual: int
var jugador = null
var esta_atacando = false
var esta_muerto = false
var direccion = Vector2.ZERO

# Estados del enemigo
enum Estado {IDLE, PERSEGUIR, ATACAR, MUERTO}
var estado_actual = Estado.IDLE

func _ready():
	vida_actual = vida_maxima
	
	# Conectar señales
	if area_deteccion:
		area_deteccion.body_entered.connect(_on_area_deteccion_body_entered)
		area_deteccion.body_exited.connect(_on_area_deteccion_body_exited)
	
	if area_ataque:
		area_ataque.body_entered.connect(_on_area_ataque_body_entered)
	
	# Iniciar animación de idle
	if animacion:
		animacion.play("idle")

func _physics_process(delta):
	if esta_muerto:
		return
	
	match estado_actual:
		Estado.IDLE:
			procesar_idle()
		Estado.PERSEGUIR:
			procesar_persecucion(delta)
		Estado.ATACAR:
			procesar_ataque()

func procesar_idle():
	# El enemigo está quieto, solo reproduce animación de idle
	if animacion and animacion.animation != "idle":
		animacion.play("idle")

func procesar_persecucion(delta):
	if not jugador:
		estado_actual = Estado.IDLE
		return
	
	# Calcular dirección hacia el jugador
	direccion = (jugador.global_position - global_position).normalized()
	
	# Mover hacia el jugador
	velocity = direccion * velocidad
	move_and_slide()
	
	# Reproducir animación de movimiento
	if animacion:
		if abs(direccion.x) > abs(direccion.y):
			animacion.play("caminar_horizontal")
			animacion.flip_h = direccion.x < 0
		else:
			animacion.play("caminar_vertical")
			if direccion.y > 0:
				animacion.play("caminar_abajo")
			else:
				animacion.play("caminar_arriba")

func procesar_ataque():
	# Durante el ataque, el enemigo no se mueve
	velocity = Vector2.ZERO
	
	if animacion and animacion.animation != "atacar":
		animacion.play("atacar")

func recibir_danio(cantidad: int):
	if esta_muerto:
		return
	
	vida_actual -= cantidad
	print("Enemigo recibió ", cantidad, " de daño. Vida restante: ", vida_actual)
	
	# Reproducir animación de daño
	if animacion:
		animacion.play("recibir_danio")
	
	# Verificar si murió
	if vida_actual <= 0:
		morir()

func morir():
	esta_muerto = true
	estado_actual = Estado.MUERTO
	
	print("¡Enemigo derrotado!")
	
	# Reproducir animación de muerte
	if animacion:
		animacion.play("morir")
	
	# Deshabilitar colisiones
	if has_node("CollisionShape2D"):
		$CollisionShape2D.disabled = true
	
	# Remover de la escena después de un tiempo
	await get_tree().create_timer(2.0).timeout
	queue_free()

func _on_area_deteccion_body_entered(body):
	if body.name == "Jugador" and not esta_muerto:
		jugador = body
		estado_actual = Estado.PERSEGUIR
		print("¡Jugador detectado! Iniciando persecución")

func _on_area_deteccion_body_exited(body):
	if body.name == "Jugador":
		jugador = null
		estado_actual = Estado.IDLE
		print("Jugador perdido de vista")

func _on_area_ataque_body_entered(body):
	if body.name == "Jugador" and not esta_muerto and not esta_atacando:
		estado_actual = Estado.ATACAR
		esta_atacando = true
		print("¡Ataque al jugador!")
		
		# Aplicar daño al jugador si tiene el método
		if body.has_method("recibir_danio"):
			body.recibir_danio(danio_contacto)
		
		# Terminar ataque después de un tiempo
		await get_tree().create_timer(1.0).timeout
		esta_atacando = false
		if jugador:
			estado_actual = Estado.PERSEGUIR
		else:
			estado_actual = Estado.IDLE

# Función para obtener información del enemigo
func obtener_info():
	return {
		"vida": vida_actual,
		"vida_maxima": vida_maxima,
		"estado": estado_actual,
		"muerto": esta_muerto
	}
