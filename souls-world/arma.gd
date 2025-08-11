extends Node2D

# Referencias a los sprites del arma
@onready var sprite: Sprite2D = $Sprite2D
@onready var animacion: AnimatedSprite2D = $AnimatedSprite2D

# Configuración del arma
var arma_actual: String = "espada_basica"
var esta_atacando = false
@export var offset_rotacion: float = 0.0  # Ajusta la rotación del arma (en radianes)

func _ready():
	print("🗡️ Arma inicializada")
	
	# Verificar que el sprite existe
	if not sprite:
		print("❌ No se encontró el nodo Sprite2D")
		print("   Asegúrate de tener un nodo Sprite2D como hijo del nodo Arma")
		return
	
	print("✅ Nodo Sprite2D encontrado")
	
	# Configurar sprite básico
	sprite.centered = true
	sprite.scale = Vector2(1.5, 1.5)  # Escala más pequeña para que no sea tan grande
	sprite.visible = true
	sprite.modulate = Color.WHITE
	position = Vector2(25, 0)  # Posición más cercana al personaje
	
	# Configurar AnimatedSprite2D si existe
	if animacion:
		animacion.visible = false  # Inicialmente oculto
		animacion.centered = true
		animacion.scale = Vector2(1.5, 1.5)  # Misma escala que el sprite
		print("✅ AnimatedSprite2D configurado")
	else:
		print("⚠️ No se encontró AnimatedSprite2D - las animaciones no funcionarán")
	
	print("✅ Configuración básica aplicada")
	
	# Cargar arma inicial
	cargar_arma("espada_basica")

func cargar_arma(nombre_arma: String):
	if not sprite:
		print("❌ No hay sprite para cargar arma")
		return
	
	arma_actual = nombre_arma
	
	# Mapeo de armas a archivos
	var armas = {
		"espada_basica": "weapon_000.png",
		"espada_larga": "weapon_001.png",
		"espada_curva": "weapon_002.png",
		"hacha": "weapon_003.png",
		"martillo": "weapon_004.png",
		"lanza": "weapon_005.png",
		"daga": "weapon_006.png",
		"maza": "weapon_007.png",
		"espada_magica": "weapon_008.png"
	}
	
	if nombre_arma in armas:
		var archivo = armas[nombre_arma]
		var ruta = "res://assets/fantasy-weapon-icons-free/Individual/No_Outline/" + archivo
		
		print("🔍 Cargando arma:", nombre_arma)
		print("   Ruta:", ruta)
		
		var textura = load(ruta)
		if textura:
			sprite.texture = textura
			print("✅ Arma cargada exitosamente")
			print("   Tamaño:", textura.get_size())
			
			# Configurar animaciones para esta arma
			configurar_animaciones_arma(nombre_arma)
		else:
			print("❌ No se pudo cargar la textura")
			print("   Verifica que el archivo existe en:", ruta)
	else:
		print("❌ Arma no encontrada:", nombre_arma)

func cambiar_arma(nuevo_nombre_arma: String):
	print("🔄 Cambiando arma a:", nuevo_nombre_arma)
	cargar_arma(nuevo_nombre_arma)

func actualizar_rotacion(direccion: Vector2, mirando_derecha: bool):
	# Calcular el ángulo para la dirección del RPG tradicional
	var angulo = direccion.angle()
	
	# Rotar el arma según la dirección (4 direcciones)
	rotation = angulo + offset_rotacion
	
	# Asegurar que el arma esté visible
	visible = true

func iniciar_animacion_ataque(direccion: String):
	if esta_atacando:
		return
	
	esta_atacando = true
	
	# Ocultar el sprite estático y mostrar la animación
	if sprite:
		sprite.visible = false
	if animacion and animacion.sprite_frames:
		animacion.visible = true
		
		# Intentar reproducir la animación direccional
		var animacion_nombre = "ataque_" + direccion
		if animacion_nombre in animacion.sprite_frames.get_animation_names():
			animacion.play(animacion_nombre)
		else:
			# Fallback a animación genérica
			if "ataque" in animacion.sprite_frames.get_animation_names():
				animacion.play("ataque")
			else:
				print("⚠️ No se encontró animación de ataque para el arma")
	
	# Usar un timer para restaurar el sprite sin bloquear
	var timer = get_tree().create_timer(0.3)  # Duración del ataque
	timer.timeout.connect(func(): 
		# Restaurar el sprite estático
		if sprite:
			sprite.visible = true
		if animacion:
			animacion.visible = false
		esta_atacando = false
	)

func configurar_animaciones_arma(nombre_arma: String):
	# Configurar las animaciones específicas para cada arma
	if not animacion:
		print("⚠️ No hay AnimatedSprite2D configurado para animaciones")
		return
	
	if not animacion.sprite_frames:
		print("⚠️ No hay SpriteFrames asignado al AnimatedSprite2D")
		print("   Por favor, crea un nuevo SpriteFrames en el Inspector para el nodo AnimatedSprite2D")
		return
	
	# Aquí puedes configurar diferentes animaciones según el tipo de arma
	# Por ejemplo, una espada puede tener animaciones diferentes a un hacha
	match nombre_arma:
		"espada_basica":
			# Configurar animaciones de espada
			pass
		"hacha":
			# Configurar animaciones de hacha
			pass
		"lanza":
			# Configurar animaciones de lanza
			pass
