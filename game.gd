extends Node2D

var rng = RandomNumberGenerator.new()

var fruits = ["Blueberry", "Lychee", "Lime", "Fig", "Starfruit", "Pear", "Mango", "Buddha-Palm", "Coconut", "Dragonfruit", "Durian"]
var queue = [fruits[rng.randi_range(0, 4)], fruits[rng.randi_range(0, 4)], fruits[rng.randi_range(0, 4)]]
var current_fruit
var fruit_position = Vector2(350, 35)

func wait(seconds: float) -> void:
	await get_tree().create_timer(seconds).timeout
	
func spawn_fruit(fruit, pos) -> RigidBody2D:
	var new_fruit = load("res://fruit-scenes/" + fruit + ".tscn").instantiate()
	new_fruit.global_position = pos
	new_fruit.combine_fruit.connect(_connect_fruit)
	add_child(new_fruit)
	return new_fruit

func _ready():
	current_fruit = spawn_fruit(queue[0], fruit_position)
	
func _physics_process(delta: float) -> void:
	var mouse_position = get_viewport().get_mouse_position()
	fruit_position.x = clamp(mouse_position.x, 310, 593)
	
	if is_instance_valid(current_fruit):
		current_fruit.global_position = fruit_position
	
func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_mask == 0:
		var new_fruit = spawn_fruit(queue.pop_front(), fruit_position)
		if is_instance_valid(current_fruit):
			current_fruit.queue_free()
		current_fruit = load("res://fruit-scenes/" + queue[0] + ".tscn").instantiate()
		add_child(current_fruit)
		queue.append(fruits[rng.randi_range(0, 4)])
		
		await get_tree().create_timer(.3).timeout
		if is_instance_valid(new_fruit):
			new_fruit.get_child(2).monitoring = true
		

func _connect_fruit(fruit1, fruit2):
	var new_fruit_position = (fruit1.global_position + fruit2.global_position) / 2
	var new_fruit = spawn_fruit(fruits[fruits.find(fruit1.get_child(0).name) + 1], new_fruit_position)
	new_fruit.get_child(2).monitoring = true
	fruit1.queue_free()
	fruit2.queue_free()
	remove_child(fruit1)
	remove_child(fruit2)
