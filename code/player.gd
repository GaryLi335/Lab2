extends Area2D

var max_speed := 1200.0
var velocity := Vector2(0, 0)
var steering_factor := 3.0
var health := 100
var boost_speed := 1800.0
var normal_speed := 1200.0
var can_move := true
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
	
	if can_move:
		var direction := Vector2(0, 0)
		direction.x = Input.get_axis("left", "right")
		direction.y = Input.get_axis("up", "down")
		if direction.length() > 1.0:
			direction = direction.normalized()
		if(Input.is_action_just_pressed("Boost")):
			can_move = false
			max_speed = boost_speed
			get_node("Timer").start()
			velocity = max_speed * direction

		var desired_velocity := max_speed * direction
		var steering := desired_velocity - velocity
		velocity += steering * steering_factor * delta
	position += velocity * delta

	
		
	var viewport_size := get_viewport_rect().size + Vector2(200,200)
	position.x = wrapf(position.x, 0, viewport_size.x)
	position.y = wrapf(position.y, 0, viewport_size.y)


func _damage(area: Area2D) -> void:
	pass # Replace with function body.
	if area.is_in_group("enemy"):
		set_health(health - 10)
	if area.is_in_group("ItemHealthPack"):
		set_health(health + 20)

func _on_timer_timeout() -> void:
	max_speed = normal_speed
	can_move = true
