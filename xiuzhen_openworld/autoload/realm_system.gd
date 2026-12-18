extends Node
## 境界系统：炼气→筑基→金丹→元婴。数据从 data/realms.json 载入。

const REALMS: Array[Dictionary] = [
	{"name": "炼气", "layers": 13, "spirit_bonus": 0.0},
	{"name": "筑基", "layers": 3,  "spirit_bonus": 50.0},
	{"name": "金丹", "layers": 3,  "spirit_bonus": 150.0},
	{"name": "元婴", "layers": 3,  "spirit_bonus": 400.0},
]

var realm_index: int = 0
var layer: int = 1
var cultivation: float = 0.0  # 当前修为

func get_realm_name() -> String:
	return REALMS[realm_index]["name"]

func get_spirit_max_bonus() -> float:
	return REALMS[realm_index]["spirit_bonus"]

func add_cultivation(amount: float) -> void:
	cultivation += amount
	# TODO: 达到阈值触发突破判定（M3）

func try_breakthrough() -> bool:
	# TODO: 校验修为+材料，成功后 realm_index/layer 进阶
	if realm_index < REALMS.size() - 1:
		realm_index += 1
		layer = 1
		EventBus.realm_changed.emit(get_realm_name(), layer)
		EventBus.breakthrough_success.emit(get_realm_name())
		return true
	return false
