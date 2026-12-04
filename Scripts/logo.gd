extends Sprite2D

var angle = PI / 2
var isPos = true
const CLAMP = PI / 8
const CHANGE = PI / 48

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if rotation >= CLAMP:
		isPos = false
		rotation = CLAMP
	elif rotation <= -(CLAMP):
		isPos = true
		rotation = -(CLAMP)
	if rotation <= (PI / 4) and isPos == true:
		angle += CHANGE
		rotation = sin(angle) * CLAMP
	elif rotation >= -(PI / 4) and isPos == false:
		angle -= CHANGE
		rotation = sin(angle) * CLAMP * delta
