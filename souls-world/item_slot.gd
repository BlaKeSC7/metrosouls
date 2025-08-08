extends TextureButton

@export var item_name: String
@export var item_icon: Texture

func _ready():
	$Icono.texture = item_icon

func set_item_data(name: String, icon: Texture, quantity: int = 1):
	item_name = name
	item_icon = icon
	if $Icono:
		$Icono.texture = icon
