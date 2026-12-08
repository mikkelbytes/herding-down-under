extends Timer

@export var time_left_seconds: int = 5  

@onready var timer: Timer = $"."

func _ready() -> void:
	timer.wait_time = 1.0
	timer.one_shot = false
	timer.timeout.connect(_on_timeout)
	

	timer.start()

func _on_timeout() -> void:
	if time_left_seconds > 0:
		time_left_seconds -= 1

	else:
		timer.stop()
		
