extends Node2D

#Le score du joueur
var score : int = 0
#les vies du joueur
var lives : int = 3
var invicible : bool = false
enum State {PLAYING, GAME_OVER}
var state: State = State.PLAYING
@onready var game_over_label: Label = $HUD/GameOvertLabel
@onready var restart_button: Button = $HUD/RestartButton



#Tableau de position possible pour les cibles.
var positions: Array[Vector2] = [Vector2(150, 150),Vector2(900, 150),Vector2(150, 500),Vector2(900, 500),Vector2(576, 120),Vector2(576, 540),]

#Référence de Target
@onready var target: Area2D = $Target
#Référence de ScoreLabel
@onready var score_label: Label = $HUD/ScoreLabel
#Référence de Obstacle
@onready var obstacle: Area2D = $Obstacle
#Référence de LivesLabel
@onready var lives_label: Label = $HUD/LivesLabel

func _ready() -> void:
	
	#Pour connecter le signal de collision au lancement du jeu
	target.collected.connect(_on_target_collected)
	obstacle.hit.connect(_on_obstacle_hit)
	

func _on_target_collected() -> void:
	
	#on joue le son
	$CoinSound.play()
	#On rajoute un point au score à chaque collision
	score += 1
	score_label.text = "Score : " + str(score)
	
	#On remet une nouvelle target avec une position aléatoire du tableau
	var nouvelle_position: Vector2 = positions.pick_random()
	while nouvelle_position == target.position:
		nouvelle_position = positions.pick_random()
	target.position = nouvelle_position
	
#fonction qui permet de gérer la perte de points de vie à la collision avec l'obstacle. La variable lives est clampé pour ne jamais descendre en dessous de 0.
func _on_obstacle_hit() -> void:
	
	if state != State.PLAYING:
		return
	if invicible:
		return
	invicible = true
	var tween := create_tween()
	tween.set_loops(5)
	tween.tween_property($Player, "modulate:a", 0.3, 0.1)
	tween.tween_property($Player, "modulate:a", 1.0, 0.1)
	$HitSound.play()
	lives = clampi(lives -1, 0, 3)
	lives_label.text = "Vies: " + str(lives)
	print("Vies restantes: ", lives)
	if lives <= 0:
		_game_over()
	
	#création d'un timer pour l'invincibilté du joueur (1 seconde)
	await get_tree().create_timer(1.0).timeout
	invicible = false
	

#fonction qui permet de restart la scene actuelle une fois qu'on presse le bouton
func _on_restart_button_pressed() -> void:
	#on enlève la pause et on restart la scène
	get_tree().paused = false
	get_tree().reload_current_scene()
	pass # Replace with function body.

func _game_over() -> void:
	$GameOver.play()
	state = State.GAME_OVER
	game_over_label.visible = true
	restart_button.visible = true
	
	#on met en pause le jeu
	get_tree().paused = true


func _on_obstacle_2_hit() -> void:
	_on_obstacle_hit()


func _on_obstacle_3_hit() -> void:
	_on_obstacle_hit()


func _on_obstacle_4_hit() -> void:
	_on_obstacle_hit()


func _on_obstacle_5_hit() -> void:
	_on_obstacle_hit()


func _on_obstacle_6_hit() -> void:
	_on_obstacle_hit()
