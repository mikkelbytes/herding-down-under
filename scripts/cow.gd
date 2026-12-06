extends CharacterBody2D

var speed = 60
var player: CharacterBody2D 
var flee_distance: float = 100
var queen: CharacterBody2D 
var is_queen := false
var is_herded := false

@export var max_queen_distance := 50.0
#@onready var n_border: CollisionShape2D = $ScreenBorders/NorthBorder
#@onready var w_border: CollisionShape2D = $ScreenBorders/WestBorder
#@onready var e_border: CollisionShape2D = $ScreenBorders/EastBorder
#@onready var s_border: CollisionShape2D = $ScreenBorders/SouthBorder


func _physics_process(_delta: float) -> void:
	velocity = Vector2.ZERO
	
	# --- herding ---
	
	if player != null:
		var distance_to_player: float = global_position.distance_to(player.global_position)
		
		if distance_to_player < flee_distance:
			var herded_direction: Vector2 = (global_position.direction_to(player.global_position) * -1.0)
			velocity = herded_direction * speed
			is_herded = true
			print("is_herded = true")
			
			
			
			
		else:
			is_herded = false
			print("is_herded = false")
			return
			
	# --- stay near queen ---

	if not is_queen and queen != null:
		var distance_to_queen = global_position.distance_to(queen.global_position)
			
		if distance_to_queen > max_queen_distance:
			var direction = global_position.direction_to(queen.global_position)
			velocity = direction * speed
			

	# if collision with wall, move in opposite direction
	#
	#if not is_herded:
		#if global_direction.x >= e_border.x:
			#global_direction.x -= direction.x
			#
		#if global.direction.y >= n_border.y:
			#global.direction.y -= direction.y
			#
		#if global.direction.x <= w_border.x:
			#global.direction.x -= direction.x
			#
		#if global_direction.y <= s_border.y:
			#global.direction.y -= direction.y
			#
			
			
			
			
	##
	
	move_and_slide()
