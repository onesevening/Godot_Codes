extends CharacterBody2D

@export var Speed : float = 100
@export var Animator : AnimatedSprite2D


@export var Shoot : PackedScene
@export var isGameover : bool = false

@export var FireAudio : AudioStreamPlayer
@export var GameoverAudio : AudioStreamPlayer
@export var RunningAudio : AudioStreamPlayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	velocity = Vector2.ZERO
	
	pass # Replace with function body.

func _process(_delta: float) -> void:
	if velocity != Vector2.ZERO and isGameover == false:
		RunningAudio.play()
	else:
		RunningAudio.stop()
	
	pass
	
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta: float) -> void:
	var input : Vector2 = Input.get_vector("left","right","up","down")
	velocity = input * Speed

	if not isGameover == true:
		move_and_slide()
	
	if velocity == Vector2.ZERO and isGameover == false:
		Animator.play("idle")
	else:
		Animator.play("run")
	
	#发射子弹
	var _shoot_input : bool = Input.is_action_just_pressed("shoot")
	#重载游戏
	var _reload_game : bool = Input.is_action_just_pressed("reload")
	
	if _shoot_input and not isGameover:
		_on_fire()
	
	if _reload_game and isGameover:
		reloadgame()
	
	
	pass
	
func gameover() -> void:
	Animator.play("idle")
	isGameover = true
	if isGameover == true:
		GameoverAudio.play()
	get_tree().current_scene.get_tree().current_scene._show_gameover()


func reloadgame() -> void:
		get_tree().reload_current_scene()


func _on_fire() -> void:
	var _shoot: Node = Shoot.instantiate()
	_shoot.position = position + Vector2(10, 0)

	get_tree().current_scene.add_child(_shoot)
	
	FireAudio.play()
	
	pass # Replace with function body.


func _print_keys() -> void:
	var input : Vector2 = Input.get_vector("left","right","up","down")
	velocity = input * Speed
	
	#print(velocity)
	pass # Replace with function body.
