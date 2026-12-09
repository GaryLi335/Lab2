extends Area2D

var item_prefabs := [preload("ItemHealthPack")]
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

var item_scene : PackedScene = item_prefabs.pick_random()
	var item_instance := item_scene.instantiate()
	add_child(item_instance)
	var viewport_size := get_viewport_rect().size
	item_instance.position = Vector2(randf_range(0, viewport_size.x), randf_range(0, viewport_size.y))
