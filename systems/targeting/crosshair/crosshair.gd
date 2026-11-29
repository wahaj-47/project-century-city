@tool
class_name Crosshair
extends Decal

@onready var _trail: Decal = get_child(0)

var _pool = []
var _n_active = 0


func _ready() -> void:
	assert(get_child_count() == 1, "Crosshair must have exactly one child")
	assert(_trail != null, "Crosshair only child must be a Decal")

	set_location(owner.global_position)
	visibility_changed.connect(_on_visibility_changed)


func set_location(p_position: Vector3) -> void:
	global_position = p_position


## Draws a trail from [codeblock] path[1] - path[n-1] [/codeblock]
func draw_trail(path: PackedVector3Array) -> void:
	if path.size() < 2: 
		hide()
		return

	show()
	var n =  maxi(path.size() - 2, 0)
	
	for i in range(n):
		var world_position = path[i + 1]
		var instance = _get_or_create_instance(i)
		instance.global_position = world_position

	for i in range(n, _n_active):
		_pool[i].hide()
	
	_n_active = n


func _get_or_create_instance(index: int) -> Decal:
	# Grab an instance from pool and return
	# Explicitly set the instance to be visible
	if index < _pool.size():
		var pooled_instance = _pool[index]
		pooled_instance.show()
		return pooled_instance

	# Create a new instance, add it to the pool, and return
	# New instance is automatically visible when created
	var instance = _trail.duplicate()
	instance.show()
	_pool.append(instance)
	add_child(instance)
	return instance


func _clear_trail() -> void:
	for instance in _pool:
		instance.hide()
	_n_active = 0


func _on_visibility_changed() -> void:
	if not visible: _clear_trail()


func _get_configuration_warnings() -> PackedStringArray:
	var warnings := PackedStringArray()

	if get_child_count() != 1: warnings.append("Crosshair must have exactly one child")
	if not get_child(0) is Decal: warnings.append("Crosshair only child must be a Decal")

	return warnings
