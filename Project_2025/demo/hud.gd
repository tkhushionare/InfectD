extends CanvasLayer #camera le affect gardaina
#References hamle leko 
@onready var antidote_label = $LabelContainer/AntidoteLabel
@onready var position_label = $LabelContainer/PositionLabel
@onready var score_label = $LabelContainer/ScoreLabel

func _process(_delta):    # Runs every frame
	if Global.player:     #Make sure the player exists before trying to access their position
		var pos = Global.player.global_position
		#Update the position label with nicely formatted coordinates (rounded to 1 decimal place).
		position_label.text = "📍 Position: (%.1f, %.1f)" % [pos.x, pos.y] 
		score_label.text = "💯 Score: %d" % Global.score
		# Count how many antidote nodes are left and show that
		antidote_label.text = "🧪 Antidotes Left: %d" % get_tree().get_nodes_in_group("Antidote").size()

@onready var popup_label = $LevelPopupLabel

# Function to show a popup text for the level
func show_level_transition(text: String):
	popup_label.text = text
	popup_label.visible = true
	await get_tree().create_timer(1.5).timeout #Wait 1.5 seconds so the player can see the popup.
	popup_label.visible = false


func _on_quit_pressed():
	$QuitSound.play()
	await get_tree().create_timer(0.1).timeout  # Waits a short time (so the sound can play)
	get_tree().change_scene_to_file("res://MainMenu.tscn") #Changes the scene back to the Main Menu
