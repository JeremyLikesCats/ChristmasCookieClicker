class_name Upgrade
extends Resource

enum EffectType {
	ARM_LENGTH,
	ADD_BASE,
	DECREASE_TIME_VALUE,
	DECREASE_TIME_MULTIPLIER,
	ADD_ADDITIVE_MULTIPLIER,
	ADD_MULTIPLICATIVE_MULTIPLIER,
}

@export var id: String
@export var display_name: String
@export var description: String
@export var icon: CompressedTexture2D

@export_category("Cost")
@export var base_cost: float
@export var cost_growth: float
@export var max_level: int # 0 for not repeating, >0 for being able to purchase multiple
var current_level: int = 1
var current_cost: float:
	get:
		return base_cost * (cost_growth ** (current_level-1))

@export_category("Effect")
@export var effect_type: EffectType
@export var effect_value: float

func on_purchased() -> void:
	pass

func apply_effect() -> void:
	pass
