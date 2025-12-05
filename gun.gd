extends Resource
class_name GunData


@export_range(0,50,0.25) var speed: float = 5
@export var paint_size: int = 1
@export var cooldown: float = 0.5
@export var ammo: int = 6
@export var reload_time: float = 2
@export var count: int = 1
@export var spread: float = 0



static func generate() -> GunData:
	var ret: GunData = new()
	ret.speed = randf_range(1,50)
	ret.paint_size = randi_range(0,4)
	ret.cooldown = randf_range(0.1,2)
	ret.count = randi_range(1,5)
	ret.spread = randf_range(0,45)
	return ret
	
