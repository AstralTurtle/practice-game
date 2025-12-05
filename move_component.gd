extends Node2D
class_name MoveComponent
@export var SPEED = 300.0

var direction: Vector2

@export var body: CharacterBody2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
 
func _physics_process(delta: float) -> void:
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	#print(direction)
	if direction:
		body.velocity = direction * SPEED
	else:
		body.velocity = body.velocity.move_toward(Vector2.ZERO, SPEED)
	#print(body.velocity)
	body.move_and_slide()
	direction = Vector2.ZERO


func set_direction(dir: Vector2):
	direction = dir
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
