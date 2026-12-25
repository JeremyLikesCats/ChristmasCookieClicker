extends Label


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	self.text = format_number(GameManager.mince_pies)
	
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
