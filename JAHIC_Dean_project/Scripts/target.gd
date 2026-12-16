extends Area2D
signal collected


func _on_body_entered(body: Node2D) -> void:
	
	#On émet un signal si le joueur entre en collision avec la cible
	if body.name == "Player" :
		print("Cible collecté")
		collected.emit()
	
