extends Control


@export var guitar_price:int

var default_prices:Array = [25,50,100,150,200,300,450,750,1250,1750]
var jetpack_fuel:Array = [150,250,350,500,750,1000,1350,1750,2150,2500]
var jetpack_cost:Array = [200,850,1750,3000,6000]
var speaker_cost:Array = [300,1000,2500,6500,1500]


var jetpack_level:int
var air_resist_level:int
var bouncy_level:int
var guitar_solo_level:int = 5
var speaker_level:int
var jetpack_fuel_level:int

var Money:int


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
		elif Global.Money <= default_prices[level -1]:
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
		elif Global.Money <= default_prices[level -1]:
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
		elif Global.Money <= default_prices[level -1]:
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
	%Page_reset.play()


func _on_speakers_pressed() -> void:
	print("speaker pressed")
	%Page_reset.play("Speakers")


func _on_ready_pressed() -> void:
	pass # Replace with function body.
