extends Node
## 全局事件总线。跨场景通信只走这里，避免硬引用节点。

# 灵力
signal spirit_changed(current: float, max_value: float)
signal spirit_depleted()
signal meditate_started()
signal meditate_finished()

# 境界
signal realm_changed(realm: String, layer: int)
signal breakthrough_success(realm: String)

# 战斗 / 五行
signal element_reaction(a: String, b: String, result: String, target: Node)
signal skill_cast(skill_id: String)
signal player_damaged(amount: float)

# 探索
signal poi_discovered(poi_id: String)
signal chest_opened(chest_id: String)
signal region_unlocked(region_id: String)
