extends Area2D
class_name Projectile



var dir: Vector2 = Vector2.RIGHT
var isDark: bool = false
@export_range(0,50,0.25) var speed: float = 5
const speed_divisor: float = 0.25
@export var paint_size: int = 1

func init(n_dir: Vector2, n_speed: float = speed, n_paint: int = paint_size, n_isDark: bool = isDark) -> void:
	dir = n_dir
	speed = n_speed
	paint_size = n_paint
	isDark = n_isDark
	set_collision_layer_value(1, false)
	set_collision_layer_value(9, true)
	set_collision_mask_value(1,false)
	for i in range(2,5) if isDark else range(6,9):
		set_collision_mask_value(i, true)
	set_collision_layer_value(6 if isDark else 2, true)
	$Sprite2D.scale =  Vector2(0.33,0.33) * (1+paint_size)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	init(dir, speed,paint_size,isDark)
	body_entered.connect(_body_entered)

func _body_entered(body: Node2D):
	queue_free()
	


func _physics_process(delta: float) -> void:
	position = position.move_toward(position + dir*speed*speed_divisor, speed)
	if Globals.shadow_map:
		Globals.shadow_map.swap_side(global_position, isDark, paint_size)
