extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func load_upgrade(upgrade: Upgrade, box: PanelContainer):
	var icon: TextureRect = box.get_node("HBoxContainer/Left/Icon")
	var level_text: RichTextLabel = box.get_node("HBoxContainer/Left/Level")
	
	var display_name: Label = box.get_node("HBoxContainer/Right/DisplayName")
	var cost_amount_text: Label = box.get_node("HBoxContainer/Right/HBoxContainer/Cost/CostAmount")
	
	var buy_button: TextureButton = box.get_node("HBoxContainer/Right/HBoxContainer/MarginContainer/BuyButton")
	
	# Set values
	icon.texture = upgrade.icon
	level_text.text = "LVL" + str(upgrade.current_level)
	
	display_name.text = upgrade.display_name
	cost_amount_text.text = str(upgrade.current_cost)
	
	# Link signals
	buy_button.pressed.connect(buy_upgrade.bind(upgrade)) 


func buy_upgrade(upgrade: Upgrade):
	upgrade.on_purchased()
