extends CharacterBody2D

@export var speed : float = 300.0




func _physics_process(delta: float) -> void:
	
	#on récpère un vecteur2D en fonction de l'input du joueur
	var direction: Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
	#on multiplie la direction obtenue par la variable speed
	velocity = direction * speed
	
	#gère la direction du joueur en fonction de son déplacement
	if velocity.length() > 0:
		rotation = velocity.angle() + PI / 2
	#fonction godot de déplacement
	move_and_slide()
	#on clamp la position du joueur pour qu'il reste dans l'écran
	position.x = clamp(position.x, 32, 1120)
	position.y = clamp(position.y, 32, 616)
