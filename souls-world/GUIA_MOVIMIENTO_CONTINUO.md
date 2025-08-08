# Guía Movimiento Continuo - Ataque y Dash

## 🎯 **MOVIMIENTO CONTINUO - ATAQUE Y DASH SIN DETENERSE**

He creado `jugador_movimiento_continuo.gd` que permite **atacar y dashear mientras te mueves**, sin detener el movimiento.

---

## 🚨 **Problema Identificado**

Los scripts anteriores detenían el movimiento durante el ataque y el dash. Quieres poder:
- **Atacar mientras te mueves**
- **Dashear mientras te mueves**
- **Movimiento fluido y continuo**

---

## ✅ **Solución de Movimiento Continuo**

### **Características del Script:**
1. **Movimiento continuo** - Nunca se detiene
2. **Ataque en movimiento** - Puedes atacar mientras caminas
3. **Dash en movimiento** - Puedes dashear mientras caminas
4. **Velocidad dinámica** - Dash aumenta la velocidad temporalmente
5. **Sin interrupciones** - El movimiento nunca se para

---

## 🎮 **Cómo Usar**

### **Paso 1: Cambiar Script**
1. Abre `jugador.tscn`
2. Selecciona el nodo del jugador
3. Cambia el script a `jugador_movimiento_continuo.gd`

### **Paso 2: Configurar Nodos**
Asegúrate de tener:
- `AnimatedSprite2D` - Para el sprite del jugador (o Sprite2D)
- `AreaAtaque` (Area2D) - Para detectar enemigos

### **Paso 3: Probar**
- **WASD** - Movimiento normal
- **J** - Atacar mientras te mueves (sprite se pone ROJO)
- **K** - Dash mientras te mueves (sprite se pone CYAN, velocidad aumenta)
- **Enter** - Debug info

---

## 🔧 **Cómo Funciona**

### **Movimiento Continuo:**
```gdscript
func procesar_movimiento():
    # Obtener dirección
    var direccion = Vector2.ZERO
    # ... obtener input ...
    
    # Calcular velocidad final
    var velocidad_final = velocidad
    
    # Si está haciendo dash, usar velocidad de dash
    if esta_haciendo_dash:
        velocidad_final = velocidad_dash
    
    # Aplicar movimiento (SIEMPRE permitir movimiento)
    if direccion.length() > 0:
        velocity = direccion * velocidad_final
    else:
        velocity = Vector2.ZERO
    
    move_and_slide()
```

### **Ataque Sin Detener:**
```gdscript
func iniciar_ataque():
    # Cambiar color (NO detener movimiento)
    if sprite:
        sprite.modulate = Color.RED
    
    # Detectar enemigos
    detectar_enemigos()
```

### **Dash Sin Detener:**
```gdscript
func iniciar_dash():
    # Cambiar color (NO detener movimiento)
    if sprite:
        sprite.modulate = Color.CYAN
```

---

## ⚡ **Comportamiento Esperado**

### **Ataque (Tecla J):**
1. **Te mueves con WASD** → Movimiento normal
2. **Presionas J** → `⚔️ ¡ATAQUE INICIADO! (moviéndose)`
3. **Sprite se pone ROJO** → 0.5 segundos
4. **Sigues moviéndote** → El movimiento NO se detiene
5. `⚔️ ¡ATAQUE TERMINADO!` → Sprite vuelve a blanco

### **Dash (Tecla K):**
1. **Te mueves con WASD** → Movimiento normal
2. **Presionas K** → `💨 ¡DASH INICIADO! (moviéndose)`
3. **Sprite se pone CYAN** → 0.3 segundos
4. **Velocidad aumenta** → Te mueves más rápido
5. **Sigues moviéndote** → El movimiento NO se detiene
6. `💨 ¡DASH TERMINADO!` → Sprite vuelve a blanco, velocidad normal

### **Movimiento Normal:**
- **WASD** funciona **SIEMPRE**
- **Nunca se detiene** el movimiento
- **Velocidad dinámica** según el estado

---

## 🐛 **Mensajes de Debug**

### **En Consola Verás:**
```
✅ Usando AnimatedSprite2D
🎮 Jugador inicializado - Movimiento continuo activado
⚔️ ¡ATAQUE INICIADO! (moviéndose)
💭 No hay enemigos en rango
⚔️ ¡ATAQUE TERMINADO!
✅ Puedes atacar de nuevo

💨 ¡DASH INICIADO! (moviéndose)
💨 ¡DASH TERMINADO!
✅ Puedes hacer dash de nuevo
```

### **Debug con Enter:**
```
=== DEBUG INFO ===
Puede atacar: true
Puede hacer dash: true
Esta atacando: false
Esta haciendo dash: false
Tiempo ataque: 0.0
Tiempo dash: 0.0
Vida: 100
Posición: (100, 100)
Sprite encontrado: true
Velocidad actual: (100, 0)
==================
```

---

## 🔍 **Diferencias Clave**

### **❌ Script Anterior:**
- Detenía el movimiento durante ataque
- Detenía el movimiento durante dash
- Movimiento interrumpido

### **✅ Script Movimiento Continuo:**
- **NUNCA** detiene el movimiento
- Ataque mientras te mueves
- Dash mientras te mueves
- Velocidad dinámica

---

## 🎯 **Por Qué Funciona**

### **1. Movimiento Siempre Activo:**
- No hay `velocity = Vector2.ZERO` que detenga
- Siempre procesa el input de movimiento
- Movimiento fluido y continuo

### **2. Velocidad Dinámica:**
- Velocidad normal: 100
- Velocidad de dash: 300
- Cambio automático según el estado

### **3. Ataque Sin Interrupciones:**
- Solo cambia el color del sprite
- No afecta el movimiento
- Puedes atacar mientras caminas

### **4. Dash Sin Interrupciones:**
- Solo cambia el color y la velocidad
- No detiene el movimiento
- Puedes dashear mientras caminas

---

## 🚀 **Ventajas de Esta Solución**

### **1. Gameplay Fluido:**
- Movimiento continuo sin interrupciones
- Ataque en movimiento
- Dash en movimiento

### **2. Control Total:**
- Siempre puedes moverte
- Siempre puedes atacar
- Siempre puedes dashear

### **3. Velocidad Dinámica:**
- Dash aumenta la velocidad temporalmente
- Movimiento más rápido durante dash
- Vuelta a velocidad normal después

---

## 🎮 **Resultado Final**

Con `jugador_movimiento_continuo.gd` tendrás:
- ✅ **Movimiento continuo sin interrupciones**
- ✅ **Ataque mientras te mueves**
- ✅ **Dash mientras te mueves**
- ✅ **Velocidad dinámica**
- ✅ **Control total del personaje**

---

¡Ahora puedes atacar y dashear mientras te mueves sin parar! 🎮⚔️
