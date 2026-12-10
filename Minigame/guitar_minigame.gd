extends Node2D

var can_interact:bool = false
@export var red_Hex:Color
@export var Grey_hex:Color
@export var Dark_Hex:Color

var current_area:Area2D
var fret_array = []
var current_target:int 
var next_rebound_new_target:bool = false

var sucessfull_hits:int = 0

signal start

func _ready() -> void:
	for i in Global.guitar_solo_level:
		fret_array.append(%Fret_container.get_child(i))
	
	for i in fret_array.size():
		print(fret_array.size())
		fret_array[i].make_visible()
	
	minigame_start()

func minigame_start():
	%AnimationPlayer.play("Left_to_right")
	new_target()

func _on_hand_area_area_entered(area: Area2D) -> void:
	if area.is_in_group("Fret"):
		can_interact = true
		current_area = area

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("forward") and can_interact and fret_array.size() >= 1:
		if current_area.return_fret() == fret_array[current_target]:
			fret_hit()
			print("you did it!")
		print("uh guess you missed")


func _on_hand_area_area_exited(area: Area2D) -> void:
	if area.is_in_group("Fret") and fret_array.size() > 0:
		if area.return_fret() == fret_array[current_target]:
			print("next_rebound_new_target is true")
			next_rebound_new_target = true
		can_interact = false
		current_area = null
		


func fret_hit():
	current_area.diasable()
	can_interact = false
	fret_array.remove_at(current_target)
	sucessfull_hits += 1
	if fret_array.size() <= 0:
		game_won()
	elif not fret_array.size() <= 0:
		new_target()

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
	start.emit()
	



func _on_rebound_area_entered(area: Area2D) -> void:
	print("rebound area entered")
	if next_rebound_new_target:
		fret_array[current_target]._on_area_2d_disable_signal()
		next_rebound_new_target = false
		fret_array.remove_at(current_target)
		if fret_array.size() > 0:
			new_target()
		else:
			game_won()
