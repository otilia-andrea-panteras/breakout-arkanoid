extends Node2D

@onready var brickObject = preload("res://scenes/brick.tscn")

var columns = 32
var rows = 7
var margin = 50

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	setupLevel()

func setupLevel():
	
	rows = 2 + GameManager.level
	
	if rows > 9:
		rows = 9
	
	var colors = getColors()
	colors.shuffle()
	
	for r in rows:
		for c in columns:
			var randomNumber = randi_range(0, 2)
			if randomNumber > 0:
				
				var newBrick = brickObject.instantiate()
				add_child(newBrick)
				newBrick.position = Vector2(margin + (34 * c), margin + (34 * r))
				
				var colorRect = newBrick.get_node('ColorRect')
				if r <= 9:
					colorRect.modulate = colors[0]
				if r < 6:
					colorRect.modulate = colors[1]
				if r < 3:
					colorRect.modulate = colors[2]
				
				


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func getColors():
	var colors = [
		Color(0,1,1,1),
		Color(0.54, 0.17, 0.89, 1),
		Color(0.68, 1, 0.18, 1),
		Color(1,0.6,1,1),
	]
	return colors


func gameOver():
	GameManager.score = 0
	GameManager.level = 1
	get_tree().reload_current_scene()

func _on_death_zone_body_exited(body: Node2D) -> void:
	gameOver()
