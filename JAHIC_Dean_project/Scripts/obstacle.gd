extends Area2D

#La vitesse de l'obstacle
@export var speed : float = 200.0

#direction initiale de l'obstacle, normalisé pour faire 1
var direction : Vector2 = Vector2(1, 0.6).normalized()

func _physics_process(delta: float) -> void:
	
	#déplacement de l'obstacle
	position += direction * speed * delta
	
	#si l'obastacle atteint les limites de la fenetre, on inverse sa direction
	if position.x < 28 or position.x > 1152 -28 :
		direction.x = -direction.x
		
	if position.y < 28 or position.y > 648 -28 :
		direction.y = -direction.y
	
