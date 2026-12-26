extends PanelContainer

var showing = false
var fade_speed = 15
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	self.position = get_viewport().get_mouse_position()
	if showing:
		if modulate.a < 1:
			modulate.a += fade_speed * delta
		if modulate.a > 1:
			modulate.a = 1 
	else:
		if modulate.a > 0:
			modulate.a -= fade_speed * delta
		if modulate.a < 0:
			modulate.a = 0


func show_self(upgrade: Upgrade):
	$Description.text = upgrade.description
	showing = true
	
func hide_self():
	showing = false
