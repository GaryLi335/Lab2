extends Node2D

var enemy_prefab = preload("res://_main_/enemy.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
	var enemy_scene : PackedScene = enemy_prefab
	var enemy_instance := enemy_scene.instantiate()
	add_child(enemy_instance)
	var viewport_size := get_viewport_rect().size
	if randi_range(4, 1) == 1:
		enemy_instance.position = Vector2(randf_range(0, viewport_size.x), 0)
	elif randi_range(3, 1) == 1:
		enemy_instance.position = Vector2(randf_range(0, viewport_size.x), viewport_size.y)
	elif randi_range(2, 1) == 1:
		enemy_instance.position = Vector2(0, randf_range(0, viewport_size.y))
	else:
		enemy_instance.position = Vector2(viewport_size.x, randf_range(0, viewport_size.y))

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass



func _on_timer_timeout() -> void:
	var enemy_scene : PackedScene = enemy_prefab
	var enemy_instance := enemy_scene.instantiate()
	add_child(enemy_instance)
	var viewport_size := get_viewport_rect().size
	if randi_range(4, 1) == 1:
		enemy_instance.position = Vector2(randf_range(0, viewport_size.x), 0)
	elif randi_range(3, 1) == 1:
		enemy_instance.position = Vector2(randf_range(0, viewport_size.x), viewport_size.y)
	elif randi_range(2, 1) == 1:
		enemy_instance.position = Vector2(0, randf_range(0, viewport_size.y))
	else:
		enemy_instance.position = Vector2(viewport_size.x, randf_range(0, viewport_size.y))
