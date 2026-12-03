extends Area2D

var max_speed := 1200.0
var velocity := Vector2(0, 0)
var steering_factor := 3.0
var health := 100

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_health(100)

func set_health(new_health: int) -> void:
	health = new_health
	if health > 100:
		health = 100
	if health < 0:
		health = 0
		queue_free()
	get_node("UI/ProgressBar").value = health
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if health <= 0:
		queue_free()
	var direction := Vector2(0, 0)
	direction.x = Input.get_axis("left", "right")
	direction.y = Input.get_axis("up", "down")
	if direction.length() > 1.0:
		direction = direction.normalized()

	var desired_velocity := max_speed * direction
	var steering := desired_velocity - velocity
	velocity += steering * steering_factor * delta
	position += velocity * delta

	
		
	var viewport_size := get_viewport_rect().size
	position.x = wrapf(position.x, 0, viewport_size.x)
	position.y = wrapf(position.y, 0, viewport_size.y)


func _damage(area: Area2D) -> void:
	pass # Replace with function body.
	if area.is_in_group("enemy"):
		set_health(health - 10)
