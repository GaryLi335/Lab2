extends Area2D
var i := false
var ship: Node2D
var speed = 533.0
func _ready() -> void:
	ship = get_tree().get_first_node_in_group("ship")#(Godot Docs – 4.2 Branch, n.d.)
func _process(delta: float) -> void:
	if i and ship != null:
		var direction = (ship.global_position - global_position).normalized()#(Godot Docs – 4.2 Branch, n.d.)
		var viewport_size := get_viewport_rect().size+ + Vector2(200,200)
		global_rotation = direction.angle() #(Godot Docs – 4.2 Branch, n.d.)
		global_position += direction * speed * delta#(Godot Docs – 4.2 Branch, n.d.)
		
		position.x = wrapf(position.x, 0, viewport_size.x)
		position.y = wrapf(position.y, 0, viewport_size.y)
#Godot docs – 4.2 branch. (n.d.). Godot Engine Documentation. Retrieved November 6, 2026, from https://docs.godotengine.org


func _on_enemys_detect_area_entered(area: Area2D) -> void:
	pass # Replace with function body.
	if area.is_in_group("ship"):
		i = true
