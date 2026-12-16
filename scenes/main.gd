extends Node

var game_running : bool
var game_over : bool
var scroll
var score
const SCROLL_SPEED : int = 4
var screen_size : Vector2
var ground_height : int
var pipes : Array
const PIPE_DELAY : int = 100
const  PIPE_RANGE : int = 200
@onready var santa: Santa = %Santa 
@onready var ground: Area2D = %Ground


func _ready():
	screen_size = get_window().size
	new_game()


func new_game():
	game_running = false
	game_over = false
	score = 0
	scroll = 0
	santa.reset()


func _input(event: InputEvent) -> void:
	if game_over == false:
		if event is InputEventMouseButton:
			if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
				if game_running == false:
					start_game()
				else:
					if santa.flying:
						santa.flap()


func start_game():
	game_running = true
	santa.flying = true
	santa.flap()
















func _process(_delta: float) -> void:
	if game_running:
		scroll += SCROLL_SPEED
		if scroll >= screen_size.x:
			scroll = 0
		ground.position.x = -scroll
