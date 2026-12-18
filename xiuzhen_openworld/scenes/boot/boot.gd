extends Node
## 启动场景：初始化存档/系统，然后切到主世界。
## M0 阶段先只打印状态，后续加载主菜单。

func _ready() -> void:
	print("[Boot] 修真开放世界 启动中…")
	print("[Boot] 当前境界: %s %d层" % [RealmSystem.get_realm_name(), RealmSystem.layer])
	# 尝试读档（失败则新开）
	if SaveSystem.load_game():
		print("[Boot] 读档成功")
	else:
		print("[Boot] 无存档，新开游戏")
	# TODO: 切到主世界场景
	# get_tree().change_scene_to_file("res://scenes/levels/world.tscn")
