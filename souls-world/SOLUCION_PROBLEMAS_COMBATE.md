# Solución de Problemas - Ataque y Dash

## 🚨 Problemas Identificados y Soluciones

### ❌ Problema 1: El ataque congela el juego
**Causa:** Problemas con timers o animaciones que no existen

**Solución:**
1. **Usar el script simplificado** `jugador_simple.gd` en lugar de `jugador.gd`
2. **Verificar que las animaciones existan** antes de reproducirlas
3. **Usar timers manuales** en lugar de nodos Timer

### ❌ Problema 2: El dash no termina
**Causa:** El dash no vuelve a la velocidad normal

**Solución:**
1. **Agregar `velocity = Vector2.ZERO`** al terminar el dash
2. **Usar timers manuales** para controlar la duración
3. **Restaurar la velocidad normal** después del dash

---

## 🔧 Cambios Realizados

### 1. Script Simplificado (`jugador_simple.gd`)
- ✅ **Timers manuales** usando `delta` en lugar de nodos Timer
- ✅ **Verificación de animaciones** antes de reproducirlas
- ✅ **Control de velocidad** para el dash
- ✅ **Estados claros** para evitar conflictos

### 2. Mejoras en el Script Original
- ✅ **Protección contra animaciones inexistentes**
- ✅ **Mejor manejo de estados**
- ✅ **Timers más robustos**

---

## 🎮 Cómo Usar el Script Simplificado

### Paso 1: Cambiar el Script
1. Abre `jugador.tscn` en el editor
2. Selecciona el nodo del jugador
3. En el Inspector, cambia el script a `jugador_simple.gd`

### Paso 2: Configurar Nodos
Asegúrate de que el jugador tenga estos nodos:
- `AnimatedSprite2D` - Para animaciones
- `AreaAtaque` (Area2D) - Para detectar enemigos
- `AreaInteraccion` (Area2D) - Para interacciones

### Paso 3: Probar
- **J** - Atacar (0.5 segundos de duración)
- **K** - Dash (0.3 segundos de duración)
- **WASD** - Movimiento normal

---

## ⚙️ Configuración Recomendada

### Variables del Jugador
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

### Área de Ataque
- **Tamaño:** 50x50 píxeles
- **Posición:** Centrada en el jugador
- **Colisión:** Configurada para detectar enemigos

---

## 🐛 Verificación de Funcionamiento

### ✅ Ataque Funciona Correctamente
- [ ] Presiona **J** y el jugador se detiene
- [ ] Se detectan enemigos en rango
- [ ] Después de 0.5 segundos vuelve a la normalidad
- [ ] Cooldown de 0.8 segundos antes del siguiente ataque

### ✅ Dash Funciona Correctamente
- [ ] Presiona **K** y el jugador se mueve rápido
- [ ] Después de 0.3 segundos se detiene completamente
- [ ] Vuelve a la velocidad normal
- [ ] Cooldown de 1.0 segundo antes del siguiente dash

### ✅ Movimiento Normal
- [ ] **WASD** funciona normalmente
- [ ] No hay conflictos con ataque o dash
- [ ] Animaciones se reproducen correctamente

---

## 🔍 Debug y Logs

### Mensajes Esperados en Consola
```
¡Ataque iniciado!
Enemigo detectado en rango: [nombre]
¡Daño aplicado a: [nombre]!
Ataque terminado
Cooldown de ataque terminado

¡Dash iniciado en dirección: (x, y)!
Dash terminado
Cooldown de dash terminado
```

### Si No Ves Estos Mensajes
1. **Verifica que las acciones de entrada estén configuradas**
2. **Asegúrate de que el script esté asignado correctamente**
3. **Revisa que los nodos necesarios existan**

---

## 🚀 Próximos Pasos

### Una Vez Que Funcione
1. **Agregar enemigos** usando `enemigo_basico.gd`
2. **Configurar el generador** de enemigos
3. **Agregar efectos visuales** si lo deseas
4. **Personalizar animaciones** de ataque

### Mejoras Futuras
- Sistema de combos
- Diferentes tipos de ataques
- Efectos de sonido
- Partículas visuales

---

## 📞 Si Aún Hay Problemas

### Verificar
1. **¿El script está asignado correctamente?**
2. **¿Las acciones de entrada están configuradas?**
3. **¿Los nodos necesarios existen?**
4. **¿Hay errores en la consola?**

### Solución Rápida
Si nada funciona, usa el script original `jugador.gd` y solo agrega:
```gdscript
# En _on_timer_dash_timeout()
velocity = Vector2.ZERO  # Agregar esta línea
```

---

¡El sistema de combate debería funcionar perfectamente ahora! 🎮⚔️
