extends Node2D

var zombie_scene = preload("res://Assets/Zombies/ZombieTemplate.tscn")

var zombies_to_spawn = [] #list of positions to spawn at
var total_zombies_to_spawn := 15 #max zombies in the level
var zombies_spawned := 0 #how many have been spawned so far
var spawning := false # flag to avoid double-spawning
var current_zombie = null #tracks the most recently spawned zombie

@onready var spawn_timer := Timer.new()  # Creates a new timer that you’ll use to delay spawns after a zombie dies
#euta zombie marepachi balla arko zombie aaucha and for that new time is created 

# Called when the spawner is added to the scene
func _ready():
	spawn_timer.wait_time = 3.0
	spawn_timer.one_shot = true #Sets the timer to wait 3 seconds and only fire once when started.
	spawn_timer.connect("timeout", Callable(self, "spawn_next_zombie")) #Connects the timer’s "timeout" signal to the spawn_next_zombie() function
	add_child(spawn_timer) #Adds the timer as a child of the spawner so it runs properly.

	zombies_to_spawn = [
		Vector2(100, 100), Vector2(200, 100), Vector2(300, 100),
		Vector2(400, 100), Vector2(500, 100), Vector2(-100, 100),
		Vector2(-200, 100), Vector2(70, 100), Vector2(473, 100),
		Vector2(-250, 100), Vector2(120, 150), Vector2(260, 180),
		Vector2(340, 120), Vector2(-120, 140), Vector2(280, 160)
	] # hand-picked positions in the scene where zombies can spawn #natural dekhauna
	zombies_to_spawn.shuffle()  #Randomizes the list so that zombies don’t always spawn in the same order

	spawn_next_zombie() #spawing the 1st zombie immediately after games start

func spawn_next_zombie():
	if spawning or zombies_spawned >= total_zombies_to_spawn:
		if zombies_spawned >= total_zombies_to_spawn:
			print(" All zombies spawned and defeated in Level 1!")
		return

	spawning = true # Set the flag so we don’t spawn two zombies at once

	if zombies_to_spawn.size() > 0:
		var pos = zombies_to_spawn.pop_front() # Take the first position in the list and remove it (POP) 
		var zombie = zombie_scene.instantiate()
		zombie.position = pos

		# Assign a random animation type (1 to 3)
		var random_type = str(randi() % 3 + 1)	
		if "anim_set" in zombie:
			zombie.anim_set = random_type

		add_child(zombie)
		current_zombie = zombie
		zombies_spawned += 1 #Add zombie to the scene, track it

#When this zombie dies, it will call on_zombie_died() — this is how we know it’s time to spawn the next one.
		if not zombie.is_connected("zombie_died", Callable(self, "on_zombie_died")):
			zombie.connect("zombie_died", Callable(self, "on_zombie_died"))

#Reset the spawning flag so future spawns are allowed
	spawning = false

func on_zombie_died():
	spawn_timer.start()
