# Configuración de Animaciones - Sistema 2D Derecha/Izquierda

## Animaciones Necesarias

Para este sistema solo necesitas **4 animaciones** en tu SpriteFrames:

### 1. Animaciones de Movimiento
- `walk_right` - Caminar hacia la derecha
- `idle_right` - Idle mirando hacia la derecha

### 2. Animaciones de Ataque
- `attack_right` - Ataque hacia la derecha
- `dash_right` - Dash hacia la derecha

## Cómo Configurar en Godot

### Paso 1: Configurar SpriteFrames
1. Selecciona tu `AnimatedSprite2D`
2. En el Inspector, asigna tu `SpriteFrames`
3. En el editor de SpriteFrames, crea las 4 animaciones mencionadas arriba

### Paso 2: Configurar el Sistema de Armas
1. Agrega un nodo `Node2D` como hijo del jugador
2. Nómbralo `Arma`
3. Agrega un `Sprite2D` como hijo del nodo `Arma`
4. Asigna el script `arma.gd` al nodo `Arma`
5. En el Inspector del nodo `Arma`:
   - Asigna la textura del arma en `Sprite Arma` (opcional, se carga automáticamente)
   - Ajusta `Offset Arma` según necesites (ej: Vector2(25, 0))
   - Configura `Nombre Arma` (ej: "espada_basica")

### Paso 3: Configurar Input
Asegúrate de tener configuradas estas acciones en Project Settings > Input Map:
- `attack` - Para atacar
- `dash` - Para hacer dash
- `ui_right`, `ui_left`, `ui_up`, `ui_down` - Para movimiento

## Sistema de Armas de Fantasía

### Armas Disponibles
El sistema incluye 10 armas de fantasía preconfiguradas:

1. **Espada Básica** (Tecla 1) - Espada estándar
2. **Espada Larga** (Tecla 2) - Espada de dos manos
3. **Espada Curva** (Tecla 3) - Espada curva
4. **Hacha** (Tecla 4) - Hacha de batalla
5. **Martillo** (Tecla 5) - Martillo de guerra
6. **Lanza** (Tecla 6) - Lanza larga
7. **Daga** (Tecla 7) - Daga corta
8. **Maza** (Tecla 8) - Maza de guerra
9. **Espada Mágica** (Tecla 9) - Espada con efectos mágicos
0. **Listar Armas** (Tecla 0) - Mostrar armas disponibles

### Controles de Armas
- **Teclas 1-9**: Cambiar arma instantáneamente
- **Tecla 0**: Mostrar lista de armas disponibles en consola

## Cómo Funciona

### Sistema de Dirección
- El personaje solo tiene animaciones hacia la derecha
- Se usa `flip_h` para voltear hacia la izquierda
- La variable `mirando_derecha` determina la dirección

### Sistema de Armas
- El arma rota 360 grados para apuntar hacia donde mira el jugador
- Se ajusta automáticamente según la dirección del personaje
- El arma se posiciona a una distancia fija del centro del jugador
- Cada arma tiene su propia configuración de escala y offset

### Movimiento
- El jugador puede moverse en 360 grados
- Las animaciones solo cambian entre derecha/izquierda
- El arma apunta hacia la dirección del movimiento

## Ejemplo de Uso

```gdscript
# El jugador se mueve hacia arriba
# - Animación: walk_right con flip_h = false
# - Arma: Rota hacia arriba (ángulo 0)

# El jugador se mueve hacia la izquierda
# - Animación: walk_right con flip_h = true
# - Arma: Rota hacia la izquierda (ángulo 180)

# El jugador ataca hacia abajo
# - Animación: attack_right con flip_h = false
# - Arma: Rota hacia abajo (ángulo 90)

# Cambiar arma
# - Presiona tecla 4 para cambiar a hacha
# - Presiona tecla 6 para cambiar a lanza
```

## Archivos del Sistema

- `jugador.gd` - Script principal del jugador
- `arma.gd` - Script del sistema de armas
- `sistema_armas.gd` - Clase para manejar múltiples armas
- `configurar_animaciones.md` - Esta documentación
