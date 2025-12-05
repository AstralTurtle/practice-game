extends Node2D
class_name ShootComponent

@export var isDark: bool = false
@export var data: GunData
var cooldown_timer: float = 99999
const shoot_offset = 0
@export var proj: PackedScene



func shoot(dir: Vector2): 
	print("shooting at" + str(dir))
	if cooldown_timer < data.cooldown: return
	print("shoot successful!")
	var projectile: Projectile = proj.instantiate()
	projectile.init(dir, data.speed, data.paint_size, isDark)
	projectile.global_position = dir * shoot_offset + global_position
	get_tree().root.get_node("/root/World").add_child(projectile)
	
	
	

func set_new_gun(new: GunData):
	data = new

func _process(delta: float) -> void:
	cooldown_timer += delta
