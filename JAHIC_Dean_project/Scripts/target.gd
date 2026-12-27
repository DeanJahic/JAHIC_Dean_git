extends Area2D
signal collected
var base_y: float
var time: float = 0.0


func _ready() -> void:
	
	base_y = position.y
	#on fait clignoter la cible pour la rendre plus vivante visuelement
	var tween = create_tween().set_loops()
	tween.tween_property($Sprite2D, "modulate:a", 0.6, 0.6)
	tween.tween_property($Sprite2D, "modulate:a", 1.0, 0.6)
	
func _on_body_entered(body: Node2D) -> void:
	
	#On émet un signal si le joueur entre en collision avec la cible
	if body.name == "Player" :
		print("Cible collecté")
		collected.emit()
	
func _process(delta: float) -> void:
	time += delta
	position.y = base_y + sin(time * 2.0) * 8.0
