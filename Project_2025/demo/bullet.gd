extends Area2D

@export var speed := 500 #units is in pixels per second
@export var max_distance := 60  # Max travel distance in pixels
var direction := Vector2.RIGHT # Stores which direction the bullet should move in 
var start_position := Vector2.ZERO # Keeps track of the bullet's original spawn position

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

func _ready(): #Called when the bullet is added to the scene
	start_position = position # Saves the bullet’s starting position for distance tracking
	sprite.play("fly")

func _process(delta):
	position += direction * speed * delta
	if position.distance_to(start_position) > max_distance:
		queue_free()

func _on_body_entered(body):
	if body.is_in_group("zombie"):
		body.take_damage()
		call_deferred("queue_free") 
