extends Node

var shadow_map: ShadowMap:
	get:
		return shadow_map if shadow_map else null
