extends Node2D

const HAIR_LERP_WEIGHT = 5
const GRAVITY = Vector2(0, 60)
const NUM_POINTS = 5
const MAX_POINT_SPACING = 3.0
const MIN_POINT_SPACING = 2.0

var points: Array[Vector2] = []
var radii = [3.5, 3.0, 2.5, 2.0, 1.5]
var colors = [Color("e43b44ff"), Color("e43b44ff"), Color("e43b44ff"),Color("e43b44ff"),Color("ffffffff")]

func _ready() -> void:
	for i in range(NUM_POINTS):
		points.append(Vector2.ZERO)

func _physics_process(delta: float) -> void:
	points[0] = global_position
	for i in range(1, NUM_POINTS):
		var prev = points[i-1]
		var current = points[i]
		# Apply gravity and interpolate
		current += GRAVITY * delta
		current = lerp(current	, points[0], HAIR_LERP_WEIGHT * delta)
		
		# Apply constraints
		var offset = current - prev
		if offset.length() > MAX_POINT_SPACING:
			current = prev + offset.normalized() * MAX_POINT_SPACING
		elif offset.length() < MIN_POINT_SPACING:
			current = prev + offset.normalized() * MIN_POINT_SPACING
		points[i] = current
	queue_redraw()
	
func _draw() -> void:
	for i in range(NUM_POINTS):
		draw_circle(to_local(points[i]), radii[i], colors[i])
