extends Node

@export var mover: MoveComponent
@export var crosshair: Crosshair
@export var shooter: ShootComponent

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func handle_aim():
	var aim = InputGatherer.get_input()["aim"]
	if aim.has("mouse"):
		crosshair.global_position = aim["mouse"]
		crosshair.hide()
	elif aim.has("controller"):
		crosshair.position = aim["controller"] * crosshair.aim_offset
		crosshair.show()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	handle_aim()

	
	
	mover.set_direction(InputGatherer.get_input()["move"])
	if InputGatherer.get_input()["shoot"]:
		shooter.shoot((crosshair.position).normalized())
	pass
