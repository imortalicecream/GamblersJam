
extends RigidBody2D

const MAX_ROTATION := deg_to_rad(75.0)
const MIN_ROTATION := deg_to_rad(-75.0)

@export_group("Aerodynamics")
@export var air_density := 0.2
@export var surface_area := 0.5
@export var lift_coefficient := 5
@export var drag_coefficient :float = 2
@export var stall_angle := 25.0
@export var aero_scale := 0.01

@export_group("Controls")
@export var thrust_force := 10000.0
@export var rotation_speed := 2.0
@export var rotation_acceleration := 4.0

var out_of_fuel:bool = false

var lift_coefficient_array:Array = [5,5.5,6,6.4,6.8,7.0,7.2,7.4,7.6,7.8,8.0]
var drag_coefficient_array:Array = [2,1.5,1.3,1.1,0.9,0.8,0.6,0.5,0.4,0.3,0.2]
var bounce_array:Array = [0.1,0.2,0.3,0.4,0.5,0.6,0.7,0.9,1.1,1.3,1.5]
var jetpack_level_array:Array = [15000,30000,60000,120000,200000]

var jetpack_active:bool =false

var hit_ground:bool = false
var lock_movement:bool = false
var death_emitted:bool = false


var first_ground_xposition: int = 0
var extreme_drag:bool

signal death
signal bounce_cord(bounce_distance)
signal start_ground_bounce


func _ready() -> void:
	linear_damp = 0.0
	linear_damp_mode = RigidBody2D.DAMP_MODE_REPLACE
	angular_damp = 0.0
	angular_damp_mode = RigidBody2D.DAMP_MODE_REPLACE
	set_from_global()
	


func set_from_global():
	#air resistance
	lift_coefficient = lift_coefficient_array[Global.air_resist_level -1]
	drag_coefficient = drag_coefficient_array[Global.air_resist_level -1]
	#bouncy 
	physics_material_override.bounce = bounce_array[Global.bouncy_level - 1]
	#jetpack stuff
	thrust_force = jetpack_level_array[Global.jetpack_level - 1]
	print(thrust_force)
	
	if Global.jetpack_level <= 0:
		thrust_force = 0
		%Jetpacks.hide()
		jetpack_active = false
		out_of_fuel = true


func pause():
	process_mode = Node.PROCESS_MODE_DISABLED


func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	if lock_movement:
		apply_central_force(Vector2(-15,15))
		return
	var current_rotation := state.transform.get_rotation()
	var turn:float
	# Rotation
	if not lock_movement:
		turn = Input.get_axis("left", "right")
	var target_rotation := turn * rotation_speed

	state.angular_velocity = move_toward(
		state.angular_velocity,
		target_rotation,
		rotation_acceleration * state.step
	)

	# Prevent rotation from crossing the limits.
	var next_rotation := current_rotation + state.angular_velocity * state.step
	if not lock_movement:
		if next_rotation > MAX_ROTATION:
			state.angular_velocity = (MAX_ROTATION - current_rotation) / state.step
		elif next_rotation < MIN_ROTATION:
			state.angular_velocity = (MIN_ROTATION - current_rotation) / state.step

	# Forward thrust
	var forward := Vector2.RIGHT.rotated(current_rotation)
	
	if Input.is_action_pressed("forward") and not lock_movement and not out_of_fuel:
		state.apply_central_force(forward * thrust_force)
		jetpack_active = true
	jetpack_animate()
	# Aerodynamics
	var velocity := state.linear_velocity
	var speed := velocity.length()

	if speed < 1.0:
		return

	var airflow :Vector2 = velocity.normalized()
	var angletofront := airflow.angle_to(forward)
	var stall := deg_to_rad(stall_angle)

	# Dynamic pressure
	var pressure := 0.5 * air_density * speed * speed

	# Lift
	var cl := clampf(angletofront / stall, -1.0, 1.0)

	if abs(angletofront) > stall:
		var stall_amount := clampf(1.0 - (abs(angletofront) - stall) / deg_to_rad(35.0), 0.0, 1.0)
		cl *= stall_amount

	var lift_direction := airflow.rotated(signf(angletofront) * PI / 2.0)
	var lift_force :Vector2 = lift_direction * pressure * surface_area * lift_coefficient * abs(cl) * aero_scale

	# Drag
	var cd := drag_coefficient + 0.08 * cl * cl
	var drag_force := -airflow * pressure * surface_area * cd * aero_scale

	state.apply_central_force(lift_force + drag_force)
	%Guy.speed_scale = clampf(velocity.length()/500,3,48)
	%Jetpacks.speed_scale = clampf(velocity.length()/500,3,48)
	%wind_sfx.volume_db = clampf(-80 + velocity.length()/200,-80,0)
 
func jetpack_animate():
	if jetpack_active:
		%Jetpacks.play(str(Global.jetpack_level) + "_Active")
		jetpack_active = false
		if %jetpack_sfx.playing == false:
			%jetpack_sfx.play()
	elif not jetpack_active:
		%Jetpacks.play(str(Global.jetpack_level) + "_Idle")
		if %jetpack_sfx.playing == true:
			%jetpack_sfx.stop()
func _physics_process(delta: float) -> void:
	if hit_ground and linear_velocity.x <= 100 and not death_emitted:
		print("MAN you deaddddd") 
		death_emitted = true
		drag_coefficient = 10
		linear_damp = 2
		physics_material_override.bounce = 0.1
		death.emit()
		var bounce_distance:int = (position.x - first_ground_xposition) * aero_scale
		print("bounce ditance is ", bounce_distance)
		bounce_cord.emit(bounce_distance)

func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("ground"):
		you_dying()
		gravity_scale = 4
		linear_damp = 0.2
		angular_damp = 2
		if first_ground_xposition == 0:
			first_ground_xposition = position.x
			print("hit ground at x cord of: ",first_ground_xposition)


func you_dying():
	start_ground_bounce.emit()
	%ground_collide_AUDIO.play()
	%Hurt_AUDIO.play()
	%Jetpacks.hide()
	%wind_sfx.stop()
	%jetpack_sfx.stop()
	hit_ground = true
	lock_movement = true
	%Guy.animation = "Crash"
	%Guy.frame = randi_range(0,3)


func _on_drag_timer_timeout() -> void:
	print("drag timer active")
	if position.y >= -5000:
		print("position is less than y -5000. position y is :",position.y)
		return
	if not extreme_drag:
		drag_coefficient += 0.6
	elif extreme_drag:
		drag_coefficient += 1.5
	print(drag_coefficient)


func _on_distance_indicator_out_of_fuel() -> void:
	out_of_fuel = true
