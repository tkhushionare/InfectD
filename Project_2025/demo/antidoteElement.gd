extends Area2D #Base Node

@export var element_name: String

func _ready(): #collision detect garcha 
	connect("body_entered", Callable(self, "_on_body_entered")) #whenever something touches this object, _on_body_entered() will run
	add_to_group("Antidote") #lets the game easily count how many antidote pieces exist using get_nodes_in_group("Antidote").


func _on_body_entered(body):
	if body.is_in_group("Player"):
		$AudioStreamPlayer2D.play()

		#  CACHE EVERYTHING before await
		var tree = get_tree()
		var scene = tree.current_scene

		Global.collect_element(element_name) #Calls a function in Global.gd to track that this element has been collected

		if tree.get_nodes_in_group("Antidote").size() == 1:
			await tree.create_timer(0.5).timeout
			if scene and scene.has_method("_check_for_next_level"): #This is where the level transition happens.
				scene._check_for_next_level()

		await tree.create_timer(0.2).timeout
		queue_free() #removes the collected element after pickup (the item dispperars after 0.2 sec)
