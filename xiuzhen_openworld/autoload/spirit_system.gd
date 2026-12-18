extends Node
## 灵力系统：御剑/踏水/攀岩消耗，打坐/丹药恢复。
## 规则：灵力 0 时禁止御剑（HUD 变灰），但不影响攀爬。

@export var max_spirit: float = 100.0
@export var current: float = 100.0

## 每秒消耗/恢复速率（M0 灰盒先给默认值，后续走 data/spirit.json）
const FLY_COST_PER_SEC: float = 12.0
const WALL_CLIMB_COST_PER_SEC: float = 4.0
const MEDITATE_REGEN_PER_SEC: float = 20.0
const IDLE_REGEN_PER_SEC: float = 2.0

var _meditating: bool = false

func _ready() -> void:
	current = max_spirit

func _process(delta: float) -> void:
	if _meditating:
		_regen(MEDITATE_REGEN_PER_SEC * delta)
	else:
		_regen(IDLE_REGEN_PER_SEC * delta)

func can_fly() -> bool:
	return current > 0.0

func consume(amount: float) -> bool:
	if current < amount:
		return false
	current = max(0.0, current - amount)
	EventBus.spirit_changed.emit(current, max_spirit)
	if current <= 0.0:
		EventBus.spirit_depleted.emit()
	return true

func _regen(amount: float) -> void:
	if current < max_spirit:
		current = min(max_spirit, current + amount)
		EventBus.spirit_changed.emit(current, max_spirit)

func start_meditate() -> void:
	_meditating = true
	EventBus.meditate_started.emit()

func stop_meditate() -> void:
	_meditating = false
	EventBus.meditate_finished.emit()

func is_meditating() -> bool:
	return _meditating
