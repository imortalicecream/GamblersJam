
extends RigidBody2D

@export_group("Aerodynamics")
@export var air_density := 1.0
@export var surface_area := 1.0
@export var lift_coefficient := 1.5
@export var drag_coefficient := 0.3
@export var stall_angle := 25.0
@export var aero_scale := 0.01

@export_group("Controls")
@export var thrust_force := 5000.0
@export var rotation_speed := 5.0
@export var rotation_acceleration := 8.0


func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:

	# ROTATION
	var turn := Input.get_axis("left", "right")
	var target_rotation := turn * rotation_speed

	state.angular_velocity = move_toward(
		state.angular_velocity,
		target_rotation,
		rotation_acceleration * state.step
	)

	# FORWARD THRUST
	if Input.is_action_pressed("forward"):
		var forward := Vector2.RIGHT.rotated(rotation)
		state.apply_central_force(forward * thrust_force)

	# AERODYNAMICS
	var velocity := state.linear_velocity
	var speed := velocity.length()

	if speed < 1.0:
		return

	var airflow := velocity.normalized()
	var forward := Vector2.RIGHT.rotated(rotation)

	# Angle of attack
	var aoa := airflow.angle_to(forward)
	var stall := deg_to_rad(stall_angle)

	# Dynamic pressure
	var pressure := 0.5 * air_density * speed * speed

	# Lift
	var cl := clampf(aoa / stall, -1.0, 1.0)

	# Reduce lift after stall
	if abs(aoa) > stall:
		var stall_amount := clampf(
			1.0 - (abs(aoa) - stall) / deg_to_rad(35.0),
			0.0,
			1.0
		)
		cl *= stall_amount

	var lift_direction := airflow.rotated(signf(aoa) * PI / 2.0)

	var lift_force :Vector2 = (
		lift_direction
		* pressure
		* surface_area
		* lift_coefficient
		* abs(cl)
		* aero_scale
	)

	# Drag
	var cd := drag_coefficient + 0.08 * cl * cl

	var drag_force := (
		-airflow
		* pressure
		* surface_area
		* cd
		* aero_scale
	)

	state.apply_central_force(lift_force + drag_force)
