extends Node2D

const HAIR_LERP_WEIGHT = 5
const GRAVITY = Vector2(0, 9.8)
const NUM_POINTS = 5
var points: Array[Vector2] = []
var radii = [4.0, 4.0, 4.0, 4.0, 4.0]
var color = Color("e43b44ff")

func _ready() -> void:
	for i in range(NUM_POINTS):
		points.append(Vector2.ZERO)

func _physics_process(delta: float) -> void:
	points[0] = global_position
	for i in range(1, NUM_POINTS):
		points[i] += GRAVITY * delta
		points[i] = lerp(points[i], points[0], HAIR_LERP_WEIGHT * delta)
	
	queue_redraw()
	
func _draw() -> void:
	for i in range(NUM_POINTS):
		draw_circle(points[i], radii[i], color)
