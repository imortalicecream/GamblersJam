extends Node


var jetpack_level:int = 0
var air_resist_level:int = 1
var bouncy_level:int = 1
var guitar_solo_level:int =1
var speaker_level:int = 0
var jetpack_fuel_level:int = 1
var boom_force:int

var Money:int = 0

var current_day:int = 1
var speaker_power:Array = [4000,8000,15000,30000,70000]

var end_cutscene_played:bool = false
var start_cutscene_played:bool = false

func update_speaker_power():
	print("this function for updating speaker power is being called")
	if speaker_level ==0:
		boom_force = 1500
		print("speaker level is 0")
	if speaker_level == 1:
		boom_force = speaker_power[speaker_level-1]
	if speaker_level == 2:
		boom_force = speaker_power[speaker_level-1]
	if speaker_level == 3:
		boom_force = speaker_power[speaker_level-1]
	if speaker_level == 4:
		boom_force = speaker_power[speaker_level-1]
	if speaker_level >= 5:
		boom_force = speaker_power[speaker_level-1]
	
