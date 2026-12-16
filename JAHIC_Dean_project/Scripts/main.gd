extends Node2D

#Le score du joueur
var score : int = 0

#Tableau de position possible pour les cibles.
var positions: Array[Vector2] = [Vector2(150, 150),Vector2(900, 150),Vector2(150, 500),Vector2(900, 500),Vector2(576, 120),Vector2(576, 540),]

#Référence de Target
@onready var target: Area2D = $Target
#Référence de ScoreLabel
@onready var score_label: Label = $HUD/ScoreLabel

func _ready() -> void:
	
	#Pour connecter le signal de collision au lancement du jeu
	target.collected.connect(_on_target_collected)

func _on_target_collected() -> void:
	
	#On rajoute un point au score à chaque collision
	score += 1
	score_label.text = "Score : " + str(score)
	
	#On remet une nouvelle target avec une position aléatoire du tableau
	var nouvelle_position: Vector2 = positions.pick_random()
	while nouvelle_position == target.position:
		nouvelle_position = positions.pick_random()
	target.position = nouvelle_position
