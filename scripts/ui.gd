extends CanvasLayer

@onready var score_label = $MarginContainer/VBoxContainer/ScoreLabel
@onready var health_label = $MarginContainer/VBoxContainer/HealthLabel
@onready var game_over_panel = $GameOverPanel

func _ready():
	add_to_group("ui")
	game_over_panel.visible = false
	update_score(0)
	update_health(3)

func update_score(new_score):
	score_label.text = "Score: " + str(new_score)

func update_health(new_health):
	health_label.text = "Health: " + str(new_health)

	# Update hearts display
	var hearts = ""
	for i in range(new_health):
		hearts += "♥ "
	health_label.text = hearts

func show_game_over():
	game_over_panel.visible = true
