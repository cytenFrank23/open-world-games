# 修真开放世界 · Xiuzhen Open World

以修真为基础的**类原神开放世界垂直切片**，Godot 4.4+ / GDScript / Forward+。
配套 **Codex + Godot MCP** 工作流。

## 快速开始
1. 安装 [Godot 4.4+](https://godotengine.org/download)（建议 4.4 或更高）。
2. 用 Godot 导入本目录：`godot --path .`
3. 主场景：`res://scenes/boot/boot.tscn`
4. 运行：`godot --path .`（或编辑器里按 F5）

## 目录速览
```
autoload/   全局单例：事件总线/存档/灵力/境界/游戏状态
entities/   玩家、敌人、NPC
skills/     功法与五行反应（数据驱动）
world/      分块流式加载、浮动原点、POI
ui/         HUD、境界突破、坊市
data/       数值表(JSON)：elements/realms/skills
scenes/     可运行场景（boot/ levels/）
tests/      单元测试
docs/       设计文档（game-design.md）
.prompts/   AI 生图/音频 prompt 存档
```

## AI 协作（Codex + Godot MCP）
- **先读 `AGENTS.md`**（代理规约）和 **`docs/game-design.md`**（设计事实来源）。
- MCP 配置模板见 `.codex/config.toml`，改 `GODOT_PATH` 后重启 Codex，`/mcp` 检查连接。
- 推荐：入门用 Coding-Solo headless；要实时改场景/截图用 Godot AI。

## 当前进度
- [x] M0 灰盒：项目骨架 + 灵力/境界/存档 autoload + 玩家控制器骨架
- [ ] M1 战斗：剑法/符法 + 五行状态机 + 元素反应
- [ ] M2 探索：分块流式加载 + 浮动原点 + 御剑飞行 + POI
- [ ] M3 成长：境界突破 UI + 灵根加成 + 背包/丹药
- [ ] M4 内容：主线小副本 + 坊市 + 存档
- [ ] M5 打磨：HLOD/LOD/性能/手柄

## 暂不做
联机、抽卡、家园、拍卖行、大地图全量、多人、语音。
