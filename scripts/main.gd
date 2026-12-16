extends Node

const PIPE_SPAWN_MARGIN := 200.0
const PIPE_GAP_SIZE := 180.0
const PIPE_TOP_MARGIN := 60.0
const PIPE_BOTTOM_MARGIN := 60.0

@export var pipe_scene : PackedScene

var game_running : bool
var game_over : bool
var scroll
var score
const SCROLL_SPEED : int = 3
var screen_size : Vector2
var ground_height : int
var pipes : Array
const PIPE_DELAY : int = 100
const  PIPE_RANGE : int = 200

@onready var santa: Santa = %Santa 
@onready var ground: Area2D = %Ground
@onready var pipe_timer: Timer = %PipeTimer
@onready var score_label: Label = %ScoreLabel
@onready var game_over_canvas: CanvasLayer = %GameOver


func _ready():
	screen_size = get_window().size
	ground_height = ground.get_node("GroundSprite").texture.get_height()
	new_game()


func new_game():
	game_over_canvas.hide()
	game_running = false
	game_over = false
	score = 0
	score_label.text = "Score : " + str(score)
	scroll = 0
	for pipe in pipes:
		pipe.queue_free()
	pipes.clear()
	generate_pipes()
	santa.reset()
	screen_size = get_viewport().get_visible_rect().size


func _input(event: InputEvent) -> void:
	if game_over == false:
		if event is InputEventMouseButton:
			if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
				if game_running == false:
					start_game()
				else:
					if santa.flying:
						santa.flap()
						check_top()


func start_game():
	game_running = true
	santa.flying = true
	santa.flap()
	pipe_timer.start()


func _process(_delta: float) -> void:
	if game_running:
		scroll += SCROLL_SPEED
		if scroll >= screen_size.x:
			scroll = 0
		ground.position.x = -scroll
		
		for pipe in pipes:
			pipe.position.x -= SCROLL_SPEED


func _on_pipe_timer_timeout() -> void:
	generate_pipes()


func generate_pipes():
	var pipe = pipe_scene.instantiate()
	
	pipe.position.x = screen_size.x + PIPE_TOP_MARGIN
	
	var min_y = PIPE_TOP_MARGIN + PIPE_GAP_SIZE / 2.0
	var max_y = screen_size.y - ground_height - PIPE_BOTTOM_MARGIN - PIPE_GAP_SIZE / 2.0
	pipe.position.y = randf_range(min_y, max_y)

	pipe.hit.connect(santa_hit)
	pipe.scored.connect(scored)
	add_child(pipe)
	pipes.append(pipe)


func scored():
	score += 1
	score_label.text = "Score : " + str(score)

func stop_game():
	game_running = false
	game_over = true
	pipe_timer.stop()
	game_over_canvas.show()
	pipe_timer.stop()
	santa.flying = false


func santa_hit():
	santa.falling = true
	stop_game()


func check_top():
	if santa.position.y < 0:
		santa.falling = true
		stop_game()


func _on_ground_hit() -> void:
	santa.falling = false
	stop_game()


func _on_game_over_restart() -> void:
	new_game()
