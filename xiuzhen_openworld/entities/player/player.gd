extends CharacterBody3D
## 玩家控制器（M0 灰盒）：移动 + 跳跃 + 攀爬 + 灵力消耗 + 打坐恢复 + 御剑飞行占位。
## 说明：灰盒阶段用简单胶囊体，手感参数先写死，M5 再调。

@export var walk_speed: float = 5.0
@export var run_speed: float = 8.0
@export var jump_velocity: float = 6.0
@export var gravity: float = 18.0
@export var fly_speed: float = 14.0
@export var climb_speed: float = 3.0

var _flying: bool = false
var _climbing: bool = false

@onready var _model: MeshInstance3D = $Model

func _physics_process(delta: float) -> void:
	# 重力
	if not is_on_floor() and not _flying and not _climbing:
		velocity.y -= gravity * delta

	# 跳跃
	if Input.is_action_just_pressed("jump") and is_on_floor() and not _flying:
		velocity.y = jump_velocity

	# 打坐
	if Input.is_action_just_pressed("meditate"):
		SpiritSystem.start_meditate()
	if Input.is_action_just_released("meditate"):
		SpiritSystem.stop_meditate()

	# 御剑飞行（消耗灵力）
	if Input.is_action_just_pressed("fly") and SpiritSystem.can_fly():
		_flying = not _flying
	if _flying:
		if not SpiritSystem.consume(SpiritSystem.FLY_COST_PER_SEC * delta):
			_flying = false
		velocity.y = Input.get_axis("move_back", "move_forward") * 0.0  # 高度由上下键控制，TODO
		_move(fly_speed)
	else:
		_move(walk_speed)

	move_and_slide()

func _move(speed: float) -> void:
	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	var dir := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if dir:
		velocity.x = dir.x * speed
		velocity.z = dir.z * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
		velocity.z = move_toward(velocity.z, 0, speed)
