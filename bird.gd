extends CharacterBody2D

const GRAVITY :int = 1000
const MAX_VEL : int = 600
var FLAP_SPEED : int = -200
var flying : bool = false
var falling : bool = false
const START_POS = Vector2(100, 400)

# Called when the node enters the scene tree for the first time.
func _ready():
	print("ready working")
	reset()

func reset():
	print("reset working")
	falling = false
	flying = false
	velocity = Vector2.ZERO
	visible = true
	global_position = START_POS
	set_rotation(0)
	
	# called every empty frame. "delta" is the elapsed time since the previous frame.
func _physics_process(delta):
	if flying or falling:
		velocity.y += GRAVITY * delta
		#terminal velocity
		if velocity.y > MAX_VEL:
			velocity.y = MAX_VEL
		if flying:
			set_rotation(deg_to_rad(velocity.y * 0.05))
			$AnimatedSprite2D.play()
		elif falling:
			set_rotation(PI/2)
			$AnimatedSprite2D.stop()
		move_and_collide(velocity * delta)
	else:
		$AnimatedSprite2D.stop()
		
func flap():
	velocity.y = FLAP_SPEED
	$AnimatedSprite2D.play()
	
