extends Node

func get_input() -> Dictionary:
	return  {
		"move": Input.get_vector("left", "right", "up", "down"),
		"aim": handle_aim(),
		"shoot": Input.is_action_pressed("shoot")
	}
	
func handle_aim():
	var joy = Input.get_vector("aim_left", "aim_right", "aim_up", "aim_down")
	var mouse = get_viewport().get_mouse_position()
	return {"controller": joy} if joy else {"mouse": mouse}
	
