extends CharacterBody2D
class_name Santa

const GRAVITY : int = 1000
const MAX_VEL : int = 600
const FLAP_SPEED : int = -500
var flying : bool = false
var falling : bool = false
const START_POS = Vector2(100, 400)

@onready var santa_animation: AnimatedSprite2D = %SantaAnimation

func _ready() -> void:
	reset()


func reset():
	flying = false
	falling = false
	position = START_POS
	set_rotation(0)


func _physics_process(delta: float) -> void:
	if flying or falling:
		velocity.y += GRAVITY * delta
		
		if velocity.y > MAX_VEL:
			velocity.y = MAX_VEL
		if flying:
			set_rotation(deg_to_rad(velocity.y * 0.05))
			santa_animation.play("flying")
		elif falling:
			set_rotation(PI / 2)
			santa_animation.stop()
		move_and_collide(velocity * delta)
	else:
		santa_animation.stop()


func flap():
	velocity.y = FLAP_SPEED
	
	
