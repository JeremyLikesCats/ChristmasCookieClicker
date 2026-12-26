extends Control

@export var upgrade_box: PackedScene
var left_column: VBoxContainer
var right_column: VBoxContainer
var tooltip: PanelContainer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	left_column = $CanvasLayer/HBoxContainer/Left
	right_column = $CanvasLayer/HBoxContainer/Right
	tooltip = $CanvasLayer/Tooltip
	display_upgrades()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func display_upgrades():
	# Left - Continuous Upgrades
	for upgrade in GameManager.continuous_upgrades:
		var box = upgrade_box.instantiate()
		load_upgrade(upgrade, box)
		left_column.add_child(box)
		
	# Right - One Time Upgrades
	for upgrade in GameManager.one_time_upgrades:
		var box = upgrade_box.instantiate()
		load_upgrade(upgrade, box)
		right_column.add_child(box)

func load_upgrade(upgrade: Upgrade, box: PanelContainer, reload=false):
	box.name = upgrade.id
	var icon: TextureRect = box.get_node("HBoxContainer/Left/Icon")
	var level_text: RichTextLabel = box.get_node("HBoxContainer/Left/Level")
	
	var display_name: Label = box.get_node("HBoxContainer/Right/DisplayName")
	var cost_amount_text: Label = box.get_node("HBoxContainer/Right/HBoxContainer/Cost/CostAmount")
	
	var buy_button: TextureButton = box.get_node("HBoxContainer/Right/HBoxContainer/MarginContainer/BuyButton")
	
	# Set values
	icon.texture = upgrade.icon
	level_text.text = "LVL" + str(upgrade.current_level)
	
	display_name.text = upgrade.display_name
	cost_amount_text.text = GameManager.format_number(upgrade.current_cost)
	
	# Link signals
	if reload == false:
		buy_button.pressed.connect(buy_upgrade.bind(upgrade)) 
		box.mouse_entered.connect(tooltip.show_self.bind(upgrade))
		box.mouse_exited.connect(tooltip.hide_self)

func reload_upgrade_box(upgrade: Upgrade):
	var box: PanelContainer
	# Continous Upgrades
	if upgrade.max_level > 0:
		box = left_column.get_node(upgrade.id)
	# One Time Upgrades
	else:
		box = right_column.get_node(upgrade.id)
	
	load_upgrade(upgrade, box, true)
	
func buy_upgrade(upgrade: Upgrade):
	if upgrade.max_level > 0:
		if upgrade.current_cost > GameManager.mince_pies:
			# Too expensive
			pass
		elif upgrade.current_level >= upgrade.max_level:
			# Already max level
			pass
		else:
			GameManager.mince_pies -= upgrade.current_cost
			# THIS MUST GO AFTER CURRENT COST BECAUSE CURRENT COST IS A COMPUTED PROPERTY!!
			upgrade.current_level += 1
			reload_upgrade_box(upgrade)
			upgrade.on_purchased()
			GameManager.apply_upgrade_effects()
	else:
		if upgrade.current_cost > GameManager.mince_pies:
			# Too expensive
			pass
		elif upgrade.current_level >= 1:
			# Already max level
			pass
		else:
			GameManager.mince_pies -= upgrade.current_cost
			# THIS MUST GO AFTER CURRENT COST BECAUSE CURRENT COST IS A COMPUTED PROPERTY!!
			upgrade.current_level += 1
			reload_upgrade_box(upgrade)
			upgrade.on_purchased()
			GameManager.apply_upgrade_effects()
