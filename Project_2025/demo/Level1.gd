extends Node2D

@onready var hud = get_node("Hud") #Gets the HUD node from the scene tree as soon as the level is loaded

#Called when the level starts
func _ready():
	Global.collected_elements.clear() #Clears the list of previously collected antidote elements
	hud.show_level_transition("LEVEL 1") # Calls the function from hud.gd to display the “LEVEL 1” popup
	
#This function is called when all antidotes are collected
func _check_for_next_level():
	var scene_path = get_tree().current_scene.scene_file_path
	match scene_path:
		"res://main_scene.tscn":
			get_tree().change_scene_to_file("res://level2.tscn")
		"res://level2.tscn":
			get_tree().change_scene_to_file("res://Level3.tscn")
		"res://Level3.tscn":
			get_tree().change_scene_to_file("res://End.tscn")
