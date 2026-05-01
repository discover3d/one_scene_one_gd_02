extends CharacterBody2D

# VELOCIDAD HORIZONTAL
const VEL_MAX = 150.0
const ACELERACION = 600.0
const DECELERACION = 800.0

# SALTO Y GRAVEDAD
const GRAVEDAD = 1000.0
const POTENCIA_SALTO = -300.0
const SALTO_EXTRA = -300.0
const DURACION_SALTO_EXTRA = 0.2

var salto_presionado = false
var tiempo_salto = 0.0

# LIMITES WORLD
const WORLD_LIMITE_IZ = -1115
const WORLD_LIMITE_DE = 2260

@onready var sprite = $Sprite2D
@onready var animationPlayer = $AnimationPlayer

func _physics_process(delta):
	# Aplicar gravedad
	if not is_on_floor():
		velocity.y += GRAVEDAD * delta
	else:
		velocity.y = 0.0
	
	var input_direction = Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left")
	
	# Movimiento horizontal
	if input_direction != 0:
		velocity.x = move_toward(velocity.x, input_direction * VEL_MAX, ACELERACION * delta)
		sprite.flip_h = input_direction < 0
	else:
		velocity.x = move_toward(velocity.x, 0, DECELERACION * delta)
	
	# Salto
	if is_on_floor() and Input.is_action_just_pressed("ui_accept"):
		salto_presionado = true
		tiempo_salto = 0.0

		# Salto base + impulso adicional basado en velocidad horizontal
		var impulso_extra = abs(velocity.x) * 0.47  # ajustable
		velocity.y = POTENCIA_SALTO - impulso_extra
	
	# Mientras se mantiene presionado el botón de salto
	if salto_presionado:
		tiempo_salto += delta
		
		if Input.is_action_pressed("ui_accept") and tiempo_salto < DURACION_SALTO_EXTRA:
			velocity.y += SALTO_EXTRA * delta
		else:
			salto_presionado = false
	
	# Limitar la posición X de Mario para que no salga del mapa
	global_position.x = clamp(global_position.x, WORLD_LIMITE_IZ, WORLD_LIMITE_DE)
	
	# Animaciones
	_update_animation(input_direction)

	move_and_slide()
	

func _update_animation(input_direction):
	if not is_on_floor():
		animationPlayer.play("Jump")
	elif input_direction != 0:
		animationPlayer.play("Walk")
	else:
		animationPlayer.play("Idle")
