extends Node


var jetpack_level:int = 5
var air_resist_level:int = 11
var bouncy_level:int = 11
var guitar_solo_level:int =3
var speaker_level:int = 5
var jetpack_fuel_level:int = 11
var boom_force:int = 2000

var Money:int = 100000

var current_day:int = 1
var speaker_power:Array = [2000,5000,10000,30000,60000]


func update_speaker_power():
	if speaker_power.size() <= speaker_level:
		boom_force = speaker_power[speaker_level-1]
	
