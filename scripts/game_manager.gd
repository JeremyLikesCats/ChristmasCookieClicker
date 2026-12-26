extends Node2D



@export var DEFAULT_MINCE_PIES = 10000
@export var DEFAULT_TIME_BETWEEN_MINCE_PIE = 0.6
@export var DEFAULT_MINCE_PIES_PER_MINCE_PIE = 1
@export var DEFAULT_ARM_LENGTH = 1


var mince_pies = DEFAULT_MINCE_PIES
var time_between_mince_pie: float = DEFAULT_TIME_BETWEEN_MINCE_PIE
var mince_pies_per_mince_pie: float = DEFAULT_MINCE_PIES_PER_MINCE_PIE
var arm_length: float = DEFAULT_ARM_LENGTH

@export var continuous_upgrades: Array[Upgrade]
@export var one_time_upgrades: Array[Upgrade]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func format_number(num) -> String:
	num = float(num)
	var final = ""
	if num >= 10**12:
		final = str(num/(10**12)).substr(0, 6) + "T"
	elif num >= 10**9:
		final = str(num/(10**9)).substr(0, 6) + "B"
	elif num >= 10**6:
		final = str(num/(10**6)).substr(0, 6) + "M"
	else:
		final = str(int(num))
	return final

func apply_upgrade_effects():
	
	time_between_mince_pie = DEFAULT_TIME_BETWEEN_MINCE_PIE
	mince_pies_per_mince_pie = DEFAULT_MINCE_PIES_PER_MINCE_PIE
	arm_length = DEFAULT_ARM_LENGTH
	var arm_length_add = 0
	var add_base = 0
	var time_value_decrease = 0
	var time_value_multiplier = 1
	var additive_mulitiplier = 1
	var multiplicative_multiplier = 1
	for upgrade in continuous_upgrades + one_time_upgrades:
		if upgrade.current_level > 0:
			match upgrade.effect_type:
				upgrade.EffectType.ARM_LENGTH:
					arm_length_add += upgrade.effect_value * upgrade.current_level
				upgrade.EffectType.ADD_BASE:
					add_base += upgrade.effect_value * upgrade.current_level
				upgrade.EffectType.DECREASE_TIME_VALUE:
					time_value_decrease += upgrade.effect_value * upgrade.current_level
				upgrade.EffectType.DECREASE_TIME_MULTIPLIER:
					time_value_multiplier *= upgrade.effect_value ** upgrade.current_level
				upgrade.EffectType.ADD_ADDITIVE_MULTIPLIER:
					additive_mulitiplier += upgrade.effect_value * upgrade.current_level
				upgrade.EffectType.ADD_MULTIPLICATIVE_MULTIPLIER:
					multiplicative_multiplier *= upgrade.effect_value ** upgrade.current_level
	print(time_value_decrease)
	time_between_mince_pie -= time_value_decrease
	time_between_mince_pie *= time_value_multiplier
	print(time_between_mince_pie)
	mince_pies_per_mince_pie += add_base
	mince_pies_per_mince_pie *= additive_mulitiplier
	mince_pies_per_mince_pie *= multiplicative_multiplier
	
	arm_length += arm_length_add
	
