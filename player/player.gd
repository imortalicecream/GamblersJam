
extends RigidBody2D

@export var air_density := 1.0
@export var drag_coefficient := 0.5
@export var surface_area := 1.0

@export var lift_coefficient := 1.5
@export var max_lift := 2.0
@export var stall_angle := 20.0
@export var stalled_lift := 0.3

@export var thrust_force := 500.0
@export var rotation_speed := 5.0


func _physics_process(delta: float) -> void:
	if Input.is_action_pressed("left"):
		rotate(-rotation_speed * delta)

	if Input.is_action_pressed("right"):
		rotate(rotation_speed * delta)

	if Input.is_action_pressed("forward"):
		apply_central_force(Vector2.UP.rotated(rotation) * thrust_force)

	if Input.is_action_just_pressed("up"):
		apply_central_impulse(Vector2(5000, -5000))


func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	var velocity = state.linear_velocity
	var speed = velocity.length()

	if speed < 0.01:
		return

	var airflow = velocity.normalized()
	var forward = Vector2.UP.rotated(rotation)

	var angle = airflow.angle_to(forward)
	var stall = deg_to_rad(stall_angle)

	var pressure = 0.5 * air_density * speed * speed

	# Drag
	var drag = -airflow * pressure * drag_coefficient * surface_area

	# Lift
	var lift_factor = clamp(angle / stall, -1.0, 1.0)

	if abs(angle) > stall:
		lift_factor *= stalled_lift

	var lift = airflow.rotated(PI / 2) * pressure * surface_area \
		* clamp(lift_factor * lift_coefficient, -max_lift, max_lift)

	state.apply_central_force(drag + lift)
