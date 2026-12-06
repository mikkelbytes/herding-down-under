extends Node2D
@onready var cattle_spawner: Node2D = $CattleSpawner
@onready var bg_music: AudioStreamPlayer2D = $BGMusic
@onready var timer =  $HUDLayer/TimerNode

@export var level_scene: PackedScene

func _ready() -> void:
	$BGMusic.play()

func _process(_delta: float) -> void:
	pass
