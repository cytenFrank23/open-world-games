# AGENTS.md — 修真开放世界 (Xiuzhen Open World)

本文件是给 AI 编程代理（Codex / Claude Code / Cursor 等，含 Godot MCP）读的项目规约。
**改动代码前先读本文件；不确定时先读 `docs/game-design.md`。**

## 项目定位
- 引擎：Godot **4.4+**，渲染 **Forward+**（PC），GDScript 为主。
- 类型：以修真为基础的类原神**开放世界垂直切片 (Vertical Slice)**。
- 当前阶段：**M0 灰盒**（角色移动/攀爬/灵力/打坐）。不要跳到联机/抽卡/家园。

## 核心设计（详见 docs/game-design.md）
- 五行生克：金木水火土 → 元素反应（如 火+木=燎原、水+金=淬锋、土+木=藤蔓）。
- 修真成长轴：炼气→筑基→金丹→元婴（境界）；金木水火土灵根决定功法亲和。
- 灵力 (Spirit) = 体力/耐力：御剑、踏水、攀岩都吃灵力；打坐/丹药恢复。
- 战斗：功法/法宝切换（非切人），近战剑法 + 符法 + 五行状态机。

## 目录约定（snake_case 文件名，PascalCase 节点名）
```
autoload/     全局单例：事件总线、存档、灵力、境界、游戏状态
entities/     玩家、敌人、NPC（场景 + 脚本）
skills/       功法/五行反应（Resource 数据驱动）
world/        分块流式加载、浮动原点、POI
ui/           HUD、境界突破、坊市
data/         数值表（CSV/JSON → 导入为 Resource）
scenes/       可运行场景（boot/、levels/）
tests/        单元测试（技能公式、存档读写）
docs/         设计文档
addons/       第三方插件（含 MCP 插件，若有）
.prompts/     AI 生图/生音频 prompt 存档
```

## 编码规则（必须遵守）
1. **数值与规则数据驱动**：功法、五行反应、境界倍率等放 `data/` 或 `skills/` 的 Resource，**逻辑不写死数值**。改平衡性只动数据。
2. **节点名 PascalCase，脚本/场景文件 snake_case**。中文只出现在 UI 文案与注释，代码标识符用英文。
3. 信号走 `EventBus`（autoload），不要跨场景硬引用节点。
4. 开放世界性能红线：
   - 地形/植被用分块 (Chunk) 流式加载，`ResourceLoader.load_threaded_request` 后台加载。
   - 远离原点 >5000 单位启用浮动原点或双精度。
   - 植被用 `MultiMeshInstance3D`；LOD 用 `visibility_range_begin/end`。
   - 存档**只存差异 (delta)**，不整图序列化。
5. 每个可运行功能完成即 `git commit`，便于回滚。

## 给代理的工作方式
- 一次只做一个**边界清晰的小任务**，先给方案 → 等确认 → 改代码 → 跑测试 → 汇报改动文件。
- 验收标准要具体（例：“灵力为 0 时禁止御剑、HUD 变灰，攀爬不受影响”），不接受“修一下”。
- 重复出现的要求沉淀回本文件，不要每次重说。

## 常用命令
- 运行（headless 校验）：`godot --headless --path . --quit`
- 运行游戏：`godot --path .`
- 导出：`godot --headless --path . --export-release "Windows Desktop" build/win/xzqw.exe`
- 测试：`godot --headless --path . -s tests/run_tests.gd`

## 暂不做（MVP 砍掉）
联机、抽卡、家园、拍卖行、大地图全量、多人、语音。垂直切片优先。
