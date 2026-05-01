extends RigidBody3D

# Torque force multipliers for each axis
var x_torque_force: float = 0.02  # For forward/backward rotation
var y_torque_force: float = 0.01  # For left/right rotation

func _ready() -> void:
	can_sleep = false
	lock_rotation = false
	angular_damp = 1.0
	linear_damp = 1.0

func _physics_process(delta: float) -> void:
	var torque = Vector3.ZERO
	
	# Always check for input release first
	if Input.is_action_just_released("ui_right") or \
	   Input.is_action_just_released("ui_left") or \
	   Input.is_action_just_released("ui_up") or \
	   Input.is_action_just_released("ui_down"):
		# Complete stop
		angular_velocity = Vector3.ZERO
		linear_velocity = Vector3.ZERO
		# Sleeping helps ensure the physics engine doesn't try to move it
		sleeping = true
		return  # Exit early to prevent any other motion this frame
	
	# Wake up the body if any button is pressed
	if Input.is_action_pressed("ui_right") or \
	   Input.is_action_pressed("ui_left") or \
	   Input.is_action_pressed("ui_up") or \
	   Input.is_action_pressed("ui_down"):
		sleeping = false
	
	# Y-axis rotation (global)
	if Input.is_action_pressed("ui_right") or Input.is_action_pressed("ui_left"):
		# Zero out non-Y components of angular velocity
		angular_velocity.x = 0
		angular_velocity.z = 0
		
		# Apply Y torque
		if Input.is_action_pressed("ui_right"):
			torque += Vector3.UP * y_torque_force
		else:
			torque += Vector3.DOWN * y_torque_force
	
	# X-axis rotation (local)
	if Input.is_action_pressed("ui_up"):
		torque += transform.basis.x * x_torque_force
	elif Input.is_action_pressed("ui_down"):
		torque += -transform.basis.x * x_torque_force
	
	# Apply torque impulse
	if torque != Vector3.ZERO:
		apply_torque_impulse(torque)
