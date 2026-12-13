extends Control

var speaker_cost:Array = [300,500,1250,2000,6000]
var jetpack_cost:Array = [200,500,1250,1750,2500]

signal update_money
signal show_cost(cost:int)

func _on_speaker_1_mouse_entered() -> void:
	if Global.speaker_level >= 0:
		%Descriptor_anim.play("sound_master")
		show_cost.emit(speaker_cost[0])


func _on_speaker_2_mouse_entered() -> void:
	if Global.speaker_level >= 1:
		%Descriptor_anim.play("Sound_master_2")
		show_cost.emit(speaker_cost[1])


func _on_speaker_3_mouse_entered() -> void:
	if Global.speaker_level >= 2:
		%Descriptor_anim.play("Audiotron3000")
		show_cost.emit(speaker_cost[2])


func _on_speaker_4_mouse_entered() -> void:
	if Global.speaker_level >= 3:
		%Descriptor_anim.play("Sonic_Boom")
		show_cost.emit(speaker_cost[3])


func _on_speaker_5_mouse_entered() -> void:
	if Global.speaker_level >= 4:
		%Descriptor_anim.play("El_Diablo")
		show_cost.emit(speaker_cost[4])







func _on_speaker_1_pressed() -> void:
	if Global.Money >= speaker_cost[0]:
		Global.Money -= speaker_cost[0]
		Global.speaker_level = 1
		%upgrade_levels.play("sound-master-2")
		update_money.emit()
		%buy_sfx.play()
		


func _on_speaker_2_pressed() -> void:
	if Global.Money >= speaker_cost[1]:
		Global.Money -= speaker_cost[1]
		Global.speaker_level = 2
		%upgrade_levels.play("audiotron3000")
		update_money.emit()
		%buy_sfx.play()


func _on_speaker_3_pressed() -> void:
	if Global.Money >= speaker_cost[2]:
		Global.Money -= speaker_cost[2]
		Global.speaker_level = 3
		%upgrade_levels.play("sonic_boom")
		update_money.emit()
		%buy_sfx.play()


func _on_speaker_4_pressed() -> void:
	if Global.Money >= speaker_cost[3]:
		Global.Money -= speaker_cost[3]
		Global.speaker_level = 4
		%upgrade_levels.play("El_Diablo")
		update_money.emit()
		%buy_sfx.play()


func _on_speaker_5_pressed() -> void:
	if Global.Money >= speaker_cost[4]:
		Global.Money -= speaker_cost[4]
		Global.speaker_level = 5
		%upgrade_levels.play("sold_out")
		update_money.emit()
		%buy_sfx.play()







#Jetpack stuff


func _on_jetpack_1_mouse_entered() -> void:
	if Global.jetpack_level >= 0:
		%Descriptor_anim.play("Jetpack_1")
		show_cost.emit(jetpack_cost[0])

func _on_jetpack_2_mouse_entered() -> void:
	if Global.jetpack_level >= 1:
		%Descriptor_anim.play("Jetpack_2")
		show_cost.emit(jetpack_cost[1])

func _on_jetpack_3_mouse_entered() -> void:
	if Global.jetpack_level >= 2:
		%Descriptor_anim.play("Jetpack_3")
		show_cost.emit(jetpack_cost[2])

func _on_jetpack_4_mouse_entered() -> void:
	if Global.jetpack_level >= 3:
		%Descriptor_anim.play("Jetpack_4")
		show_cost.emit(jetpack_cost[3])

func _on_jetpack_5_mouse_entered() -> void:
	if Global.jetpack_level >= 4:
		%Descriptor_anim.play("Jetpack_5")
		show_cost.emit(jetpack_cost[4])


func _on_jetpack_1_pressed() -> void:
	if Global.Money >= jetpack_cost[0]:
		Global.Money -= jetpack_cost[0]
		Global.jetpack_level = 1
		%upgrade_levels.play("Jetpack_2")
		update_money.emit()
		%buy_sfx.play()


func _on_jetpack_2_pressed() -> void:
	if Global.Money >= jetpack_cost[1]:
		Global.Money -= jetpack_cost[1]
		Global.jetpack_level = 2
		%upgrade_levels.play("Jetpack_3")
		update_money.emit()
		%buy_sfx.play()


func _on_jetpack_3_pressed() -> void:
	if Global.Money >= jetpack_cost[2]:
		Global.Money -= jetpack_cost[2]
		Global.jetpack_level = 3
		%upgrade_levels.play("Jetpack_4")
		update_money.emit()
		%buy_sfx.play()


func _on_jetpack_4_pressed() -> void:
	if Global.Money >= jetpack_cost[3]:
		Global.Money -= jetpack_cost[3]
		Global.jetpack_level = 4
		%upgrade_levels.play("Jetpack_5")
		update_money.emit()
		%buy_sfx.play()


func _on_jetpack_5_pressed() -> void:
	if Global.Money >= jetpack_cost[4]:
		Global.Money -= jetpack_cost[4]
		Global.jetpack_level = 5
		%upgrade_levels.play("Jetpack_soldout")
		update_money.emit()
		%buy_sfx.play()
