# Sistema de Interacciones - MetroSouls

## Descripción General

El sistema de interacciones permite al jugador interactuar con objetos del mundo usando la tecla **E**. Los objetos interactuables incluyen cofres, puertas, NPCs, y cualquier otro elemento que requiera interacción del jugador.

## Configuración del Jugador

### 1. Agregar Área de Interacción

El jugador necesita un nodo `Area2D` llamado `AreaInteraccion` como hijo. Este nodo detectará objetos cercanos.

```gdscript
# En la escena del jugador, agregar:
- Area2D (nombre: "AreaInteraccion")
  - CollisionShape2D (configurar forma circular o rectangular)
```

### 2. Agregar Indicador Visual

Para mostrar cuándo puedes interactuar, agrega un indicador visual:

**Opción A: Indicador con Sprites**
```gdscript
- Sprite2D (nombre: "IndicadorInteraccion")
  - Script: indicador_interaccion.gd
  - Configurar iconos en el inspector
```

**Opción B: Indicador con Texto**
```gdscript
- Label (nombre: "IndicadorInteraccion")
  - Script: indicador_texto.gd
  - Se configura automáticamente
```

### 3. Configurar Input Mapping

En Godot, ir a **Project Settings > Input Map** y agregar:
- **Action Name**: `interactuar`
- **Key**: `E`

O usar el archivo `input_map.cfg` proporcionado.

## Tipos de Objetos Interactuables

### 1. Cofres (Chest)

Los cofres pueden contener oro, items, o estar vacíos.

**Propiedades configurables:**
- `contiene_oro`: Cantidad de oro en el cofre
- `contiene_items`: Array de nombres de items

**Comportamiento:**
- Se abre una sola vez
- Muestra contenido en consola
- Cambia apariencia visual al abrirse

**Ejemplo de uso:**
```gdscript
# En el inspector del cofre:
contiene_oro = 25
contiene_items = ["Poción de Vida", "Espada de Hierro"]
```

### 2. Puertas (Door)

Las puertas pueden ser simples o requerir llaves.

**Propiedades configurables:**
- `escena_destino`: Escena a la que transporta
- `posicion_destino`: Posición específica en la nueva escena
- `requiere_llave`: Si necesita llave para abrir
- `llave_requerida`: Nombre de la llave requerida

**Comportamiento:**
- Se puede abrir/cerrar
- Puede transportar a otra escena
- Requiere llave si está configurada

## Cómo Crear Objetos Interactuables

### 1. Crear un Cofre

1. Crear un nodo `StaticBody2D`
2. Asignar el script `cofre.gd`
3. Agregar un nodo `Sprite2D` como hijo
4. Agregar un nodo `CollisionShape2D` como hijo
5. Configurar las propiedades en el inspector

### 2. Crear una Puerta

1. Crear un nodo `StaticBody2D`
2. Asignar el script `puerta.gd`
3. Agregar un nodo `Sprite2D` como hijo
4. Agregar un nodo `CollisionShape2D` como hijo
5. Configurar las propiedades en el inspector

## Estructura de Nodos Requerida

### Para Cofres:
```
StaticBody2D (script: cofre.gd)
├── Sprite2D
└── CollisionShape2D
```

### Para Puertas:
```
StaticBody2D (script: puerta.gd)
├── Sprite2D
└── CollisionShape2D
```

## Funciones del Sistema

### Jugador (`jugador.gd`)

- `manejar_interacciones()`: Detecta la tecla E
- `interactuar_con_objeto()`: Ejecuta la interacción
- `mostrar_indicador_interaccion()`: Muestra indicador visual
- `actualizar_objeto_actual()`: Encuentra el objeto más cercano

### Objetos Interactuables

- `es_interactuable()`: Retorna si se puede interactuar
- `interactuar()`: Ejecuta la acción específica del objeto
- `obtener_descripcion()`: Retorna descripción del objeto

## Personalización

### Crear Nuevos Tipos de Objetos

1. Crear un nuevo script que herede de `ObjetoInteractuable`
2. Sobrescribir el método `interactuar()`
3. Implementar la lógica específica del objeto

**Ejemplo:**
```gdscript
extends ObjetoInteractuable

func _ready():
	super._ready()
	nombre_objeto = "Fogata"
	descripcion = "Una fogata caliente"

func interactuar():
	print("Te calientas junto al fuego")
	# Lógica específica de la fogata
```

### Agregar Efectos Visuales

- Cambiar sprites en `interactuar()`
- Usar `AnimatedSprite2D` para animaciones
- Modificar `modulate` para efectos de color

### Agregar Sonidos

```gdscript
# En el método interactuar() del objeto
AudioManager.play_sound("nombre_del_sonido")
```

## Solución de Problemas

### El jugador no puede interactuar
1. Verificar que existe el nodo `AreaInteraccion`
2. Confirmar que el input mapping está configurado
3. Revisar que los objetos tienen el método `es_interactuable()`

### Los objetos no se detectan
1. Verificar que tienen `CollisionShape2D`
2. Confirmar que están en la misma capa de colisión
3. Revisar que el área de interacción es suficientemente grande

### Las interacciones no funcionan
1. Verificar que los objetos heredan de `ObjetoInteractuable`
2. Confirmar que tienen el método `interactuar()` implementado
3. Revisar la consola para mensajes de error

## Próximas Mejoras

- [ ] Sistema de inventario integrado
- [ ] Efectos de partículas
- [ ] Animaciones de apertura
- [ ] Sistema de llaves más robusto
- [ ] Interfaz de usuario para mostrar contenido
- [ ] Sonidos de interacción
- [ ] Efectos de pantalla (fade in/out)
