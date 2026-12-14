extends Node2D

@export var pipe_scene : PackedScene

var game_running : bool
var game_over : bool
var scroll
var score
const SCROLL_SPEED : int = 4
var scree_size : Vector2i
var pipes : Array
var ground_height : int
var PIPES_DELAY : int = 100
const PIPE_RANGE : int = 200
var screen = 0

# Called when the node enters the scene tree for the first time.
func _ready():
	ground_height = $ground.get_node("Sprite2D").texture.get_height()
	screen = get_window().size
	print("main script working")
	new_game()

func new_game():
	#reset variables
	game_running = false
	game_over = false
	score = 0
	scroll = 0
	get_tree().call_group("pipess", "queue_free")
	pipes.clear()
	#generate starting pipes
	generate_pipes()
	$bird.reset()
	$Button.hide()
	print("new game working")
	
	
func _input(event):
	if game_over == false:
		if event is InputEventMouseButton:
			if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
				if game_running == false:
					start_game()
				else:
					if $bird.flying:
						$bird.flap()
						check_top()

func start_game():
	game_running = true
	$bird.flying = true
	$bird.flap()
	#start pipe timer
	$PipeTimer.one_shot = false
	$PipeTimer.wait_time = 3
	$PipeTimer.start()

# Called every frame. "delts" is the elapsed time since the previous frame.
func _process(_delta):
	if game_running:
		scroll += SCROLL_SPEED
		#reset scroll
		if scroll >= screen.x:
			scroll = 0
		#move ground node
		$ground.position.x = -scroll
		#moves pipes
		for pipe in pipes:
			pipe.position.x -= SCROLL_SPEED

func _on_pipe_timer_timeout():
	print("timer fired")
	generate_pipes()
	
func generate_pipes():
	var pipe = pipe_scene.instantiate()
	print ("pipe generated")
	pipe.position.x = screen.x + PIPES_DELAY
	pipe.position.y = (screen.y - ground_height)/2 + randi_range(-PIPE_RANGE, PIPE_RANGE)
	pipe.mit.connect(bh)
	add_child(pipe)
	pipes.append(pipe)


func check_top():
	if $bird.position.y < 0:
		$bird.falling = true
		stop_game()
		


func stop_game():
	$PipeTimer.stop()
	$bird.flying = false
	game_running = false
	game_over = true
	reset_physics_interpolation()
	$Button.show()

func bh():
	print("bird hit")
	$bird.falling = true
	stop_game()

func _on_ground_hit():
	print("ground hit")
	$bird.falling = false
	stop_game()




func _on_button_restart() -> void:
	new_game()
