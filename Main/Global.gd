extends Node


var jetpack_level:int = 0
var air_resist_level:int = 1
var bouncy_level:int = 1
var guitar_solo_level:int =1
var speaker_level:int = 0
var jetpack_fuel_level:int = 1
var boom_force:int = 2000

var Money:int = 0

var current_day:int = 1
var speaker_power:Array = [2000,5000,10000,30000,60000]

var end_cutscene_played:bool = false
var start_cutscene_played:bool = false

func update_speaker_power():
	if speaker_level == 0:
		boom_force = 1000
	elif speaker_power.size() <= speaker_level:
		boom_force = speaker_power[speaker_level-1]
	
	
