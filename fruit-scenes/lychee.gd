extends RigidBody2D

signal combine_fruit(fruit1, fruit2)

func _physics_process(delta: float) -> void:
	if $CombineArea.monitoring:
		var bodies = %CombineArea.get_overlapping_bodies()
		for body in bodies:
			if body.is_in_group("Lychee") and body != self:
				print(body)
				combine_fruit.emit(self, body)
