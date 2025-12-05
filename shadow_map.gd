extends TileMapLayer
class_name ShadowMap


const SHADOWATLAS: int = 0
@export_category("Debug")
@export_subgroup("Click to Swap")
@export var enable_click_to_swap: bool
@export var swap_to_dark: bool
@export var swap_size: int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Globals.shadow_map = self

func swap_side(pos: Vector2, toDark: bool, size: int):
	var map_pos = local_to_map(to_local(pos))
	set_cell(map_pos, SHADOWATLAS, Vector2i(0,0) if toDark else Vector2i(1,0))
	for i in range(-size, size+1):
		for j in range(-size, size+1):
			var new_pos = map_pos + Vector2i(i,j)
			set_cell(new_pos, SHADOWATLAS, Vector2i(0,0) if toDark else Vector2i(1,0))
	
func _input(event: InputEvent) -> void:
	if enable_click_to_swap and event is InputEventMouseButton:
		var mouse = event as InputEventMouseButton
		swap_side(mouse.global_position, swap_to_dark, swap_size)
		
