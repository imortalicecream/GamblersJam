extends Control


@export var guitar_price:int

var default_prices:Array = [25,50,100,150,200,300,450,550,800,1250]
var jetpack_fuel:Array = [150,250,350,500,750,1000,1250,1500,1750,2000]



func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("left"):
		get_tree().reload_current_scene()

func _ready() -> void:
	update_personal()
	update_speaker()
	update_jetpack()
	update_money()

func _on_ready_pressed() -> void: # leave shop and go to main game
	print(Global.speaker_level)
	
	get_tree().change_scene_to_file("uid://bxcl3t6ne54eq") #main scene
	

func update_personal():
	%Aero_upgrade.value = Global.air_resist_level
	%Guitar_upgrade.value = Global.guitar_solo_level
	%Bouncy_upgrade.value = Global.bouncy_level
	if default_prices.size() >= Global.guitar_solo_level:
		if Global.Money < default_prices[Global.guitar_solo_level -1]:
			%Cooler_Guitar_Solo.disabled = true
			%Cost.text = ""
	else:
		%Cooler_Guitar_Solo.disabled = true
		%Cost.text = ""
	if default_prices.size() >= Global.air_resist_level:
		if Global.Money < default_prices[Global.air_resist_level -1]:
			%Aerodynamic_hair.disabled = true
			%Cost.text = ""
	else:
		%Aerodynamic_hair.disabled = true
		%Cost.text = ""
	if default_prices.size() >= Global.bouncy_level:
		if Global.Money < default_prices[Global.bouncy_level -1]:
			%Bouncy_Suit.disabled = true
			%Cost.text = ""
	else:
		%Bouncy_Suit.disabled = true
		%Cost.text = ""

func update_speaker():
	if Global.speaker_level == 0:
		%upgrade_levels.play("sound-master")
	elif Global.speaker_level == 1:
		%upgrade_levels.play("sound-master-2")
	elif Global.speaker_level == 2:
		%upgrade_levels.play("audiotron3000")
	elif Global.speaker_level == 3:
		%upgrade_levels.play("sonic_boom")
	elif Global.speaker_level == 4:
		%upgrade_levels.play("El_Diablo")
	elif Global.speaker_level == 5:
		%upgrade_levels.play("sold_out")


func update_jetpack():
	if Global.jetpack_level == 0:
		%upgrade_levels.play("Jetpack_1")
	elif Global.jetpack_level == 1:
		%upgrade_levels.play("Jetpack_2")
	elif Global.jetpack_level == 2:
		%upgrade_levels.play("Jetpack_3")
	elif Global.jetpack_level == 3:
		%upgrade_levels.play("Jetpack_4")
	elif Global.jetpack_level == 4:
		%upgrade_levels.play("Jetpack_5")
	elif Global.jetpack_level == 5:
		%upgrade_levels.play("Jetpack_soldout")
	print(Global.jetpack_level)
	
	#update jetpack fuel
	%Jetpack_fuel_bar.value = Global.jetpack_fuel_level
	if jetpack_fuel.size() >= Global.jetpack_fuel_level:
		if Global.Money < jetpack_fuel[Global.jetpack_fuel_level -1]:
			%Jetpack_fuel_button.disabled = true
			%Cost.text = ""
	else:
		%Jetpack_fuel_button.disabled = true
		%Cost.text = ""


func update_money():
	%Cash.text = str(Global.Money)


func _on_aerodynamic_hair_mouse_entered() -> void:
	%Descriptor_anim.play("Aero_hair")
	if default_prices.size() >= Global.air_resist_level:
		%Cost.text = str(-default_prices[Global.air_resist_level -1])
func _on_bouncy_suit_mouse_entered() -> void:
	%Descriptor_anim.play("Bouncy_suit")
	if default_prices.size() >= Global.bouncy_level:
		%Cost.text = str(-default_prices[Global.bouncy_level -1])

func _on_cooler_guitar_solo_mouse_entered() -> void:
	%Descriptor_anim.play("guitar_solo")
	if default_prices.size() >= Global.guitar_solo_level:
		%Cost.text = str(-default_prices[Global.guitar_solo_level -1])
		

func _on_cooler_guitar_solo_pressed() -> void:
	var level = Global.guitar_solo_level
	if default_prices.size() >= level:
		if Global.Money >= default_prices[level -1]:
			Global.Money -= default_prices[level -1]
			Global.guitar_solo_level += 1
			level = Global.guitar_solo_level
			%Guitar_upgrade.value = level 
			update_money()
			%buy_sfx.play()
		elif Global.Money < default_prices[level -1]:
			%Cooler_Guitar_Solo.disabled = true
			%Cost.text = ""
	if default_prices.size() >= level:
		%Cost.text = str(-default_prices[level -1])
	else:
		%Cost.text = ""
		%Cooler_Guitar_Solo.disabled = true

func _on_aerodynamic_hair_pressed() -> void:
	var level = Global.air_resist_level
	if default_prices.size() >= level:
		if Global.Money >= default_prices[level -1]:
			Global.Money -= default_prices[level -1]
			Global.air_resist_level += 1
			level = Global.air_resist_level
			%Aero_upgrade.value = level 
			update_money()
			%buy_sfx.play()
		elif Global.Money < default_prices[level -1]:
			%Aerodynamic_hair.disabled = true
			%Cost.text = ""
	if default_prices.size() >= level:
		%Cost.text = str(-default_prices[level -1])
	else:
		%Cost.text = ""
		%Aerodynamic_hair.disabled = true

func _on_bouncy_suit_pressed() -> void:
	var level = Global.bouncy_level
	if default_prices.size() >= level:
		if Global.Money >= default_prices[level -1]:
			Global.Money -= default_prices[level -1]
			Global.bouncy_level += 1
			level = Global.bouncy_level
			%Bouncy_upgrade.value = level 
			update_money()
			%buy_sfx.play()
		elif Global.Money < default_prices[level -1]:
			%Bouncy_Suit.disabled = true
			%Cost.text = ""
	if default_prices.size() >= level:
		%Cost.text = str(-default_prices[level -1])
	else:
		%Cost.text = ""
		%Bouncy_Suit.disabled = true






#side tab buttons

func _on_personal_pressed() -> void:
	%Page_reset.play("personal_capabilities")


func _on_jetpack_pressed() -> void:
	%Page_reset.play("Jetpacks")
	update_jetpack()


func _on_speakers_pressed() -> void:
	print("speaker pressed")
	%Page_reset.play("Speakers")
	update_speaker()







func _on_control_update_money() -> void:
	update_money()

func show_cost(cost):
	%Cost.text = str(-cost)


func _on_control_show_cost(cost: int) -> void:
	show_cost(cost)






func _on_jetpack_fuel_button_mouse_entered() -> void:
	%Descriptor_anim.play("jetpack_fuel")
	if jetpack_fuel.size() >= Global.jetpack_fuel_level:
		%Cost.text = str(-jetpack_fuel[Global.jetpack_fuel_level -1])

func _on_jetpack_fuel_button_pressed() -> void:
	var level = Global.jetpack_fuel_level
	if jetpack_fuel.size() >= level:
		print("the jetpack fuel button is pressed", str(Global.jetpack_level))
		if Global.Money >= jetpack_fuel[level -1] and Global.jetpack_level >= 1:
			print("you should have bought it")
			Global.Money -= jetpack_fuel[level -1]
			Global.jetpack_fuel_level += 1
			level = Global.jetpack_fuel_level
			%Jetpack_fuel_bar.value = level 
			update_money()
			%buy_sfx.play()
		elif Global.Money < jetpack_fuel[level -1]:
			%Jetpack_fuel_button.disabled = true
			%Cost.text = ""
	if jetpack_fuel.size() >= level:
		%Cost.text = str(-jetpack_fuel[level -1])
	else:
		%Cost.text = ""
		%Jetpack_fuel_button.disabled = true







func clear_cost():
	%Cost.text = ""
	%Descriptor_anim.play("RESET")

func _on_jetpack_1_mouse_exited() -> void:
	clear_cost()

func _on_jetpack_2_mouse_exited() -> void:
	clear_cost()

func _on_jetpack_3_mouse_exited() -> void:
	clear_cost()

func _on_jetpack_4_mouse_exited() -> void:
	clear_cost()

func _on_jetpack_5_mouse_exited() -> void:
	clear_cost()

func _on_speaker_1_mouse_exited() -> void:
	clear_cost()

func _on_speaker_2_mouse_exited() -> void:
	clear_cost()

func _on_speaker_3_mouse_exited() -> void:
	clear_cost()

func _on_speaker_4_mouse_exited() -> void:
	clear_cost()

func _on_speaker_5_mouse_exited() -> void:
	clear_cost()


func _on_aerodynamic_hair_mouse_exited() -> void:
	clear_cost()

func _on_bouncy_suit_mouse_exited() -> void:
	clear_cost()


func _on_cooler_guitar_solo_mouse_exited() -> void:
	clear_cost()

func _on_jetpack_fuel_button_mouse_exited() -> void:
	clear_cost()
