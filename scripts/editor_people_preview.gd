@tool
extends Node3D
## Builds animated, editor-only examples using the same character rigs as gameplay.

var _actors: Array[Dictionary] = []
var _time := 0.0


func _ready() -> void:
	if not Engine.is_editor_hint():
		return
	_add_actor("peter", "Player_Peter", Vector3(0, 0, 0), false)
	_add_actor("ubc", "NPC_Civilian_Male", Vector3(-4, 0, 1), true,
		0xf4c28a, 0x47586a, 0x33384a, 0x2a1a08)
	_add_actor("ubc", "NPC_Civilian_Female", Vector3(4, 0, 1), true,
		0xd99770, 0x586a4a, 0x4a2a1a, 0xaa8866, true)
	_add_actor("vip_suit", "NPC_VIP", Vector3(-8, 0, 5), true)
	_add_actor("guard_suit", "NPC_Bodyguard", Vector3(8, 0, 5), true)
	_add_actor("nathan", "NPC_Walking_Civilian", Vector3(0, 0, 7), true)
	set_process(true)


func _process(delta: float) -> void:
	if not Engine.is_editor_hint():
		return
	_time += delta
	for actor_data in _actors:
		var actor: Node3D = actor_data.node
		if is_instance_valid(actor):
			Human.animate(actor, _time * 4.0 + actor_data.phase, actor_data.moving)


func _add_actor(kind: String, actor_name: String, actor_position: Vector3,
		moving: bool, skin := -1, shirt := -1, pants := -1, hair := -1,
		female := false) -> void:
	var actor := Human.build_model(kind, skin, shirt, pants, hair, -1, female)
	actor.name = actor_name
	actor.position = actor_position
	add_child(actor)
	_actors.append({
		"node": actor,
		"moving": moving,
		"phase": float(_actors.size()) * 1.3,
	})
