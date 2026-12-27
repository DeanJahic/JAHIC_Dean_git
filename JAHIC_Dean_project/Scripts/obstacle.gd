extends Area2D

#La vitesse de l'obstacle
@export var speed : float = 200.0

# on déclare le signal "hit"
signal hit 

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
	
	#rotation de l'obstacle pour le rendre plus vivant
	rotation += delta * 0.5

func _on_body_entered(body: Node2D) -> void:
	
	if body.name == "Player" :
		print("touché")
	#quand le joueur rentre en collision avec l'obstacle, on émet let signal "hit"
	hit.emit()
	pass # Replace with function body.
