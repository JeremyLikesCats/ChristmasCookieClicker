extends Node2D

const MINCE_PIE_TIME = 0.01
var mince_pie_cooldown = 0

const SPAWN_HEIGHT = -50

@export var mince_pie: PackedScene

var MINCE_PIE_RANGE = [0, 320]

var rng = RandomNumberGenerator.new()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	mince_pie_cooldown += delta
	if mince_pie_cooldown > MINCE_PIE_TIME:
		spawn_mince_pie()
		mince_pie_cooldown = 0


func spawn_mince_pie() -> void:
	var x = rng.randf_range(MINCE_PIE_RANGE[0], MINCE_PIE_RANGE[1])
	var mince_pie_instance = mince_pie.instantiate()
	mince_pie_instance.global_position = Vector2(x, SPAWN_HEIGHT)
	self.add_child(mince_pie_instance)
	
