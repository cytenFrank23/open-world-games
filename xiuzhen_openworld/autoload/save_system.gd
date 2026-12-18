extends Node
## 差异存档：只存进度/背包/已交互对象，不整图序列化。
## 二进制用 store_var，文件放 user://saves/。

const SAVE_DIR := "user://saves/"
const SAVE_FILE := "user://saves/slot0.save"

func _ready() -> void:
	DirAccess.make_dir_recursive_absolute(SAVE_DIR)

func save_game() -> void:
	var data := {
		"version": 1,
		"realm_index": RealmSystem.realm_index,
		"layer": RealmSystem.layer,
		"cultivation": RealmSystem.cultivation,
		"spirit": SpiritSystem.current,
		"inventory": GameState.inventory,
		"opened_chests": GameState.opened_chests,
		"discovered_pois": GameState.discovered_pois,
		"unlocked_regions": GameState.unlocked_regions,
	}
	var f := FileAccess.open(SAVE_FILE, FileAccess.WRITE)
	if f:
		f.store_var(data)  # 二进制，比 JSON 紧凑
		f.close()
		print("[SaveSystem] saved -> ", SAVE_FILE)

func load_game() -> bool:
	if not FileAccess.file_exists(SAVE_FILE):
		return false
	var f := FileAccess.open(SAVE_FILE, FileAccess.READ)
	if not f:
		return false
	var data = f.get_var()
	f.close()
	if typeof(data) != TYPE_DICTIONARY:
		return false
	RealmSystem.realm_index = data.get("realm_index", 0)
	RealmSystem.layer = data.get("layer", 1)
	RealmSystem.cultivation = data.get("cultivation", 0.0)
	SpiritSystem.current = data.get("spirit", SpiritSystem.max_spirit)
	GameState.inventory = data.get("inventory", {})
	GameState.opened_chests = data.get("opened_chests", [])
	GameState.discovered_pois = data.get("discovered_pois", [])
	GameState.unlocked_regions = data.get("unlocked_regions", [])
	print("[SaveSystem] loaded <- ", SAVE_FILE)
	return true
