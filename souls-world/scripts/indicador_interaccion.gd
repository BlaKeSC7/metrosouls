extends Sprite2D

@export var icono_cofre: Texture2D
@export var icono_puerta: Texture2D
@export var icono_generico: Texture2D

var objeto_actual = null

func _ready():
	# Inicialmente oculto
	visible = false
	
	# Configurar el icono genérico por defecto
	if icono_generico:
		texture = icono_generico

func actualizar_icono(objeto):
	objeto_actual = objeto
	
	if not objeto:
		visible = false
		return
	
	# Determinar qué icono mostrar basado en el tipo de objeto
	if objeto is ObjetoInteractuable:
		var nombre = objeto.obtener_nombre().to_lower()
		
		if "cofre" in nombre and icono_cofre:
			texture = icono_cofre
		elif "puerta" in nombre and icono_puerta:
			texture = icono_puerta
		elif icono_generico:
			texture = icono_generico
	
	visible = true

func ocultar():
	visible = false
	objeto_actual = null

func obtener_objeto_actual():
	return objeto_actual
