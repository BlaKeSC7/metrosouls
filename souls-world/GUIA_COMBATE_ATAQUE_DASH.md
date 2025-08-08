# Guía de Combate - Ataque y Dash

## 🎯 Resumen de Nuevas Funcionalidades

Se han agregado las siguientes funcionalidades al juego:
- ✅ **Sistema de Ataque** con cooldown y animaciones
- ✅ **Sistema de Dash** con velocidad aumentada y cooldown
- ✅ **Sistema de Vida** para jugador y enemigos
- ✅ **Enemigos Básicos** con IA de persecución y ataque
- ✅ **Efectos Visuales** de combate
- ✅ **UI de Debug** para monitorear el estado del juego
- ✅ **Generador de Enemigos** automático

---

## 🎮 Controles

### Controles del Jugador
- **WASD** - Movimiento
- **J** - Atacar
- **K** - Dash
- **E** - Interactuar
- **F1** - Mostrar/Ocultar Debug UI

### Controles del Mouse
- **Click Izquierdo** - Atacar (alternativo)

---

## ⚔️ Sistema de Ataque

### Características
- **Tecla**: J o Click Izquierdo
- **Cooldown**: 0.8 segundos
- **Duración**: 0.5 segundos
- **Daño**: 10 puntos
- **Rango**: 50 píxeles

### Cómo Funciona
1. Presiona **J** para atacar
2. El jugador se detiene durante el ataque
3. Se detectan enemigos en rango automáticamente
4. Se aplica daño a todos los enemigos en rango
5. Se reproduce animación de ataque según la dirección

### Animaciones de Ataque
- `atacar_derecha` - Ataque horizontal
- `atacar_abajo` - Ataque hacia abajo
- `atacar_arriba` - Ataque hacia arriba

---

## 🚀 Sistema de Dash

### Características
- **Tecla**: K
- **Cooldown**: 1.0 segundo
- **Duración**: 0.3 segundos
- **Velocidad**: 300 (3x la velocidad normal)
- **Dirección**: Basada en input actual o última dirección

### Cómo Funciona
1. Presiona **K** para hacer dash
2. El jugador se mueve rápidamente en la dirección especificada
3. La animación se reproduce más rápido (2x velocidad)
4. No se puede atacar durante el dash
5. Útil para esquivar enemigos o moverse rápidamente

---

## ❤️ Sistema de Vida

### Jugador
- **Vida Máxima**: 100 puntos
- **Efecto de Daño**: Pantalla roja temporal
- **Invulnerabilidad**: 0.5 segundos después de recibir daño
- **Muerte**: Reinicia la escena

### Enemigos
- **Vida Máxima**: 30 puntos (configurable)
- **Daño de Contacto**: 5 puntos
- **Animación de Muerte**: Se reproduce antes de desaparecer
- **Respawn**: Automático después de 10 segundos

---

## 👾 Sistema de Enemigos

### Comportamiento
1. **Idle**: El enemigo está quieto
2. **Persecución**: Detecta al jugador y lo persigue
3. **Ataque**: Cuando está cerca, ataca al jugador
4. **Muerte**: Se reproduce animación y desaparece

### Configuración
- **Velocidad**: 50 píxeles/segundo
- **Rango de Detección**: Configurable en el área de detección
- **Rango de Ataque**: Configurable en el área de ataque

---

## 🎨 Efectos Visuales

### Efectos Disponibles
- **Pantalla de Daño**: Roja temporal cuando el jugador recibe daño
- **Partículas de Ataque**: Se emiten en la dirección del ataque
- **Partículas de Dash**: Se emiten detrás del jugador durante el dash
- **Partículas de Muerte**: Se emiten cuando un enemigo muere
- **Efecto Crítico**: Texto "¡CRÍTICO!" flotante
- **Efecto Esquiva**: Texto "ESQUIVA" flotante
- **Parpadeo**: Para indicar invulnerabilidad
- **Impacto**: Efecto visual de impacto

---

## 🛠️ Configuración y Personalización

### Variables del Jugador (jugador.gd)
```gdscript
@export var velocidad := 100
@export var velocidad_dash := 300
@export var duracion_dash := 0.3
@export var cooldown_dash := 1.0
@export var duracion_ataque := 0.5
@export var cooldown_ataque := 0.8
@export var rango_ataque := 50.0
@export var vida_maxima := 100
```

### Variables del Enemigo (enemigo_basico.gd)
```gdscript
@export var velocidad := 50
@export var vida_maxima := 30
@export var danio_contacto := 5
```

### Variables del Generador (generador_enemigos.gd)
```gdscript
@export var max_enemigos := 5
@export var tiempo_respawn := 10.0
```

---

## 📁 Estructura de Archivos

### Scripts Principales
- `jugador.gd` - Lógica del jugador con ataque y dash
- `enemigo_basico.gd` - IA básica de enemigos
- `generador_enemigos.gd` - Generación automática de enemigos
- `efectos_combate.gd` - Efectos visuales de combate
- `ui_debug.gd` - Interfaz de debug

### Configuración
- `project.godot` - Acciones de entrada (atacar, dash)

---

## 🔧 Configuración en el Editor

### 1. Configurar el Jugador
1. Abre `jugador.tscn`
2. Agrega los siguientes nodos al jugador:
   - `AreaAtaque` (Area2D con CollisionShape2D)
   - `TimerDash` (Timer)
   - `TimerCooldownDash` (Timer)
   - `TimerAtaque` (Timer)
   - `TimerCooldownAtaque` (Timer)

### 2. Configurar Enemigos
1. Crea una nueva escena para el enemigo
2. Agrega los nodos necesarios:
   - `AnimatedSprite2D` para animaciones
   - `AreaDeteccion` para detectar al jugador
   - `AreaAtaque` para el rango de ataque
   - `CollisionShape2D` para colisiones

### 3. Configurar el Generador
1. Agrega el script `generador_enemigos.gd` a un nodo
2. Asigna la escena del enemigo en la variable `enemigo_scene`
3. Configura las posiciones de spawn

---

## 🎯 Consejos de Uso

### Combate Efectivo
1. **Usa el dash para esquivar**: Cuando un enemigo te persigue, usa K para alejarte rápidamente
2. **Mantén distancia**: Los enemigos solo atacan cuando están muy cerca
3. **Ataque en grupo**: Si hay varios enemigos cerca, un ataque puede dañar a todos
4. **Observa los cooldowns**: La UI de debug te muestra cuándo puedes atacar o hacer dash

### Optimización
1. **Ajusta la velocidad de dash** según el tamaño del mapa
2. **Modifica el rango de ataque** para balancear el combate
3. **Ajusta la vida de los enemigos** según la dificultad deseada
4. **Configura el número máximo de enemigos** según el rendimiento

---

## 🐛 Solución de Problemas

### El Jugador No Ataca
1. Verifica que las acciones de entrada estén configuradas
2. Asegúrate de que el área de ataque esté configurada
3. Revisa que los timers estén conectados correctamente

### Los Enemigos No Aparecen
1. Verifica que la escena del enemigo esté asignada en el generador
2. Asegúrate de que las posiciones de spawn estén dentro del mapa
3. Revisa que el generador esté en la escena principal

### Efectos Visuales No Funcionan
1. Verifica que los nodos de partículas estén configurados
2. Asegúrate de que las texturas estén cargadas
3. Revisa que los efectos estén conectados a las señales correctas

---

## 🚀 Próximos Pasos

### Mejoras Sugeridas
1. **Sistema de Combos**: Ataques en cadena
2. **Diferentes Tipos de Armas**: Espadas, lanzas, etc.
3. **Sistema de Experiencia**: Niveles y mejoras
4. **Enemigos Más Complejos**: Con diferentes comportamientos
5. **Efectos de Sonido**: Para ataques, dash y combate
6. **Sistema de Inventario**: Para armas y objetos
7. **Bosses**: Enemigos más poderosos con patrones únicos

### Integración con el Sistema Existente
- Los cofres pueden contener armas y objetos de combate
- El sistema de interacción puede incluir NPCs que enseñen técnicas
- El sistema de colisiones puede incluir trampas y obstáculos

---

## 📝 Notas de Desarrollo

### Cambios Realizados
- Se modificó `jugador.gd` para incluir estados y lógica de combate
- Se agregaron acciones de entrada en `project.godot`
- Se crearon scripts para enemigos, efectos y debug
- Se mantuvieron todas las funcionalidades existentes

### Compatibilidad
- Todos los cambios son compatibles con el sistema existente
- Las nuevas funcionalidades son opcionales y se pueden deshabilitar
- El código está documentado y es fácil de modificar

---

¡Disfruta del nuevo sistema de combate! 🎮⚔️
