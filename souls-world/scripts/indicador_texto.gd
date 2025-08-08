extends Label

var objeto_actual = null

func _ready():
	# Configuración inicial
	text = "Presiona E"
	visible = false
	
	# Configurar el estilo del texto
	add_theme_font_size_override("font_size", 16)
	add_theme_color_override("font_color", Color.WHITE)
	add_theme_constant_override("outline_size", 2)
	add_theme_color_override("font_outline_color", Color.BLACK)

func actualizar_icono(objeto):
	objeto_actual = objeto
	
	if not objeto:
		visible = false
		return
	
	# Mostrar texto específico según el tipo de objeto
	if objeto is ObjetoInteractuable:
		var nombre = objeto.obtener_nombre().to_lower()
		
		if "cofre" in nombre:
			text = "Presiona E para abrir"
		elif "puerta" in nombre:
			text = "Presiona E para entrar"
		else:
			text = "Presiona E para interactuar"
	
	visible = true

func ocultar():
	visible = false
	objeto_actual = null

func obtener_objeto_actual():
	return objeto_actual
