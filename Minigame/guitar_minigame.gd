extends Node2D

var can_interact:bool = false
var game_ready_state:bool = true
@export var red_Hex:Color
@export var Grey_hex:Color
@export var Dark_Hex:Color

var current_area:Area2D
var fret_array = []
var current_target:int 
var next_rebound_new_target:bool = false
var rebound_num:int = 0

var sucessfull_hits:int = 0

signal start

func _ready() -> void:
	for i in Global.guitar_solo_level:
		fret_array.append(%Fret_container.get_child(i))
	
	for i in fret_array.size():
		print(fret_array.size())
		fret_array[i].make_visible()
		
	if Global.speaker_level <= 0:
		%Preset.play("Speaker_0")
	elif Global.speaker_level <= 1:
		%Preset.play("Speaker_1")
	elif Global.speaker_level <= 2:
		%Preset.play("Speaker_2")
	elif Global.speaker_level <= 3:
		%Preset.play("Speaker_3")
	elif Global.speaker_level <= 4:
		%Preset.play("Speaker_4")
	elif Global.speaker_level <= 5:
		%Preset.play("Speaker_5")


func countdown():
	%AnimationPlayer.play("count_down")
	await %AnimationPlayer.animation_finished
	minigame_start()
func minigame_start():
	%AnimationPlayer.play("Left_to_right")
	new_target()

func _on_hand_area_area_entered(area: Area2D) -> void:
	if area.is_in_group("Fret"):
		can_interact = true
		current_area = area

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("next") and can_interact and fret_array.size() >= 1:
		if current_area.return_fret() == fret_array[current_target]:
			fret_hit()
			print("you did it!")
		print("uh guess you missed")
	
	if Input.is_action_just_pressed("next") and game_ready_state:
		game_ready_state = false
		countdown()


func _on_hand_area_area_exited(area: Area2D) -> void:
	if area.is_in_group("Fret") and fret_array.size() > 0:
		if area.return_fret() == fret_array[current_target]:
			print("next_rebound_new_target is true")
			next_rebound_new_target = true
			rebound_num += 1
		can_interact = false
		current_area = null
		


func fret_hit():
	current_area.diasable()
	can_interact = false
	fret_array.remove_at(current_target)
	sucessfull_hits += 1
	%Strum.play()
	if %Amp_anims.has_animation(str(sucessfull_hits)):
		%Amp_anims.play(str(sucessfull_hits))
	if fret_array.size() <= 0:
		game_won()
	elif not fret_array.size() <= 0:
		new_target()
		%AnimationPlayer.speed_scale += 0.1

func new_target():
	if fret_array.size() > 0:
		current_target = randi_range(0,fret_array.size() -1)
		fret_array[current_target]._on_area_2d_active_signal()
	else:
		print("game finished")


func game_won():
	%AnimationPlayer.play("Finale") 
	%Player_guitar.play("Roll")
	print(sucessfull_hits)
	%AnimationPlayer.queue("hide_ui")
	await get_tree().create_timer(3).timeout
	%Custscene.start()
	start.emit(sucessfull_hits)
	await get_tree().create_timer(0.5).timeout
	%Speaker.hide()
	%Player_guitar.hide()
	await %Explosion.animation_finished
	%Explosion.hide()
	



func _on_rebound_area_entered(area: Area2D) -> void:
	print("rebound area entered")
	if next_rebound_new_target and rebound_num >= 2:
		fret_array[current_target]._on_area_2d_disable_signal()
		next_rebound_new_target = false
		fret_array.remove_at(current_target)
		rebound_num = 0
		if fret_array.size() > 0:
			new_target()
		else:
			game_won()
