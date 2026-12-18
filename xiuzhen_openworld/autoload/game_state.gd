extends Node
## 全局游戏状态：背包、任务进度、已交互对象（用于差异存档）。

var inventory: Dictionary = {}       # item_id -> count
var discovered_pois: Array[String] = []
var opened_chests: Array[String] = []
var unlocked_regions: Array[String] = []

func add_item(item_id: String, count: int = 1) -> void:
	inventory[item_id] = inventory.get(item_id, 0) + count

func mark_chest_opened(chest_id: String) -> void:
	if chest_id not in opened_chests:
		opened_chests.append(chest_id)
	EventBus.chest_opened.emit(chest_id)
