---
title: 修真开放世界 · GDD v3.0 规划思维导图
markmap:
  colorFreezeLevel: 2
  maxWidth: 320
---

# 《修真开放世界》GDD v3.0

## ① 产品与世界观（§1–§3）
### 一句话定位
- 五行生克战斗 × 御剑丈量山水 × 闭关破境仪式的第三人称修真开放世界
### 七大体验支柱 P1–P7
- P1 御剑凌空
- P2 五行相生相克（10 反应）
- P3 闭关破境（22 层 + 心魔劫）
- P4 山水有灵（POI 高密度）
- P5 道法自然（功法自由构筑）
- P6 一钥开一境，万径通幽 ★v3.0
- P7 衣袂飘飘，同道相逢 ★v3.0
- 反支柱：不抽卡、不卖数值、不做实时同屏 PVP
### 平台与性能
- 主渲染基线 Compatibility（PC/Web/Android 一致）
- PC 可选 Forward+ 高画质预设
- v1.0：Win x64 + Web + Android 验证
- v2.0：+ 在线账号/云存档/交易行
### 核心循环
- 秒级：挂元素 → 反应 → 破韧 → 拾取
- 分钟级：御剑/攀爬 → 扫描 → 解谜/宝箱
- 小时级：主线/悬赏 → 炼丹炼器 → 闭关破境
- 长线：收集/图鉴/好感/灵田/染色
### 黄金一小时
- 0–3 分 开场与落霞村
- 15–22 分 测灵根 + 解锁御剑
- 35–45 分 首次五行反应教学
- 45–60 分 净化灵脉节点 → 传送 + 神识

## ② 系统设计（§4–§9）
### 成长（§4）
- 四维属性：根骨/悟性/神识/气运
- 三出身：剑宗遗孤 / 药谷传人 / 散修游侠
- 灵根三档：天灵根 / 双灵根 / 杂灵根
- 22 层境界 L1–L22（炼气→筑基→金丹→元婴）
- 大境界破境仪式：引灵 → 运转 → 心魔劫
- 26 门功法：普攻/主动/身法/心法/绝技
- 双功法盘切换 + 本命法宝 + 道韵绝技
### 战斗（§6）
- 伤害公式 + DamageResolver 管线
- 五行 10 种两两反应（burning/quench/…）
- 元素附着与衰减、ICD
- 破韧 → 破防 → 易伤 → 抗性恢复
- 状态效果：燃烧/流血/回春/禁疗/破甲/易伤
- 敌人 AI 状态机 + 3 普通底模 + 精英/Boss
- Boss 苍梧（世界）+ 隐藏 Boss 蚀灵根母
### 探索（§5）
- 移动状态机：走/跑/跳/闪避/攀岩/踏水/御剑
- 灵力 = 探索体力 + 功法资源（双用）
- 神识扫描发现隐藏点
- 昼夜/天气/灵潮日
- 区域禁制：五区远景 + 提示（v1.0）
### 世界（§7）
- 六区：青岚谷 / 丹霞岭 / 万剑冢 / 沧澜泽 / 流沙古国 / 昆仑天阙
- 青岚谷 v1.0：3.2×3.2 km + 地底 3 层 + 云上悬岛
- 九片区：落霞盆地/北崖云脊/东岭赤霞/南泽雾林/西崖剑壁/灵脉洞网/青木宗地宫/神木根庭/云上听风悬岛
- POI ≈ 110（12 灵脉/43 宝箱/12 解谜/7 观景/8 妖巢/8 奇遇/…）
- 世界 Boss / 世界事件 / 势力声望 / 坊市经济
### 生活与制造（§8）
- 背包 60 格 + 仓库 + 堆叠/品质
- 炼丹：火候小游戏 + 品质阈值
- 炼器：强化 + 词条 + 炉温
- 制符：传送符/攻伐符
- 洞府：灵田/丹房/聚灵阵
- 掉落表 + 商店 + 绑定/流通两轨（预留）
### 任务与叙事（§9）
- QuestSystem：接取/阶段/目标/奖励幂等
- 主线 7 章（第一幕–第五幕闭环）
- 支线 14 条 / 悬赏 3 类 / 奇遇 8 个
- 对话系统：条件选项 + 效果 + flag

## ③ 表现层（§10–§12）
### UI「墨卷金章」（§10）
- 颜色 token / 字体 / 间距体系
- HUD：血/灵力/境界/功法盘/小地图/追踪
- 菜单：背包/角色/功法/丹炉/地图/任务/图鉴/设置
- 手柄支持 + 键位重绑
- 无障碍：字号/色弱/字幕/减少闪烁
### 美术「工笔青绿·卡通三维」（§11）
- 色彩脚本（各片区主色）
- 角色/敌人造型规范
- 场景分层 + VFX + Shader 清单
- 资产预算 + 占位优先策略（M0–M3 胶囊人/白模）
### 音频（§12）
- 东方民乐 × 环境 × 仙侠空灵
- 总线：Master/BGM/SFX/Ambient/UI/Voice
- 自适应音乐状态（探索/战斗/Boss/破境）
- 曲目表 + SFX 清单

## ④ 技术架构（§13）
### 工程与 Autoload
- 目录结构（autoload/scenes/scripts/data/tests/assets）
- Autoload 顺序：Settings→EventBus→DataRegistry→…→SceneRouter
- EventBus 信号全集
- 实体组件树（CharacterBody3D + 组件）
- 物理层 1–9 层名与用途（判定与体积分离）
### 核心模块
- DataRegistry：JSON 加载 + 强校验 + 缓存
- CombatMath 纯函数 + DamageResolver 管线
- Player 状态机 + TouchHud 适配
- ChunkManager 64m 区块流式 + 浮动原点
- NavigationRegion3D + 流场/寻路节流
- SaveSystem v2：版本化/校验/备份/原子写
- SceneRouter：区域/副本切换与转场
### 性能与质量
- 预算：≤4ms/帧区块提交、对象池、AnimationTree 仅近处
- 画质预设：低/中/高/极致（Compatibility 子集）
- 输入重绑与 `settings.cfg`
- 编码规范（类型优先、≤400 行、禁用清单）
- 测试策略：`tests/run_tests.gd` 12+ 测试文件
- 调试：F3 浮层、训练场、控制台命令
- 构建：三端导出预设（见 §20）

## ⑤ 里程碑与协作（§14–§16）
### M0 骨架
- icon.svg、autoload 扩展、可见启动场景
- 测试运行器 + 数据校验脚本
### M1 数值内核
- 22 层 / 10 反应 / 26 功法 / 物品 / 敌人 / 掉落
- 训练场木桩复现 10 反应
### M2 手感
- Player 控制 + 战斗反馈 + 御剑/踏水/攀岩
### M3 世界
- 3.2km 地表流式 + 落霞村 + 9 片区白模 + 12 灵脉
### M4 内容
- 7 章主线 + 14 支线 + D1–D5 + 生活制造 + 苍梧
- Web 每日出包，手机浏览器可跑首章
### M5 交付
- UI/音频/美术升级 + Win/Web/Android 三端发布
### M6 在线（v2.0）
- Online-1 账号云存档 → Online-2 账本/拍卖行/邮件 → Online-3 交易/好友/排行
### Codex 协作手册（§15）
- 固定开场 5 步：AGENTS → §13 → 系统章节 → §14 → §16
- 任务模板 + 交付报告格式
- 硬性禁止 8 条（硬编码/跳 DataRegistry/…）
### 附录（§16）
- 16.A 数据表清单
- 16.B JSON Schema（realms/elements/skills/items/keys_gates/quests）
- 16.C 默认键位表（键鼠/手柄/触屏）
- 16.D 数值速查
- 16.E 术语表
- 16.F 存档结构速查
- 16.G 构建检查单

## ⑥ v3.0 扩展（§17–§20）
### §17 宏大世界与三钥五路 ★
- 单区标准：≥16km² 地表 + 3 立体层 + 9 片区 + 3 古令 + 5 副本 + 40 箱
- 三层实现：地表流式 / 地底独立场景 / 云上独立场景
- 青岚谷三钥：古令·生 / ·蕴 / ·归 + 墨阳残符
- D1 古修士洞府（符印，主线三）
- D2 神木树心（生令，主线五→苍梧）
- D3 青木宗地宫（生令，长篇支线）
- D4 风铃塔（蕴令，隐藏支线）
- D5 蚀根之巢（归令，灵潮 S 评级）
- C1 灵潮试炼（时间钥，归令来源）
- 捷径回路：D1→北崖栈道 / D2→根须井 / D3→遗址碑 / D4→听风台 / D5→暗渠
- 无死锁：钥匙依赖图静态校验无环
### §18 角色·服饰·叙事连续性 ★
- 24 位具名角色（云栖/苏青鸢/阿吉/雷大柱/钱多多/老柳/墨渊…）
- 3 位灵伴：苏青鸢 / 阿吉 / 鹿鸣
- 服饰：法衣（属性）vs 时装（外观）
- 部件：衣袍/头饰/面饰/背饰/武器幻化
- 三通道染色 + 套装 + 获取途径
- 叙事圣经：characters/timeline/flags/style-guide/glossary
- 剧本文件规范 + 七章 beat sheet + flags 连续性
### §19 联网与交易 ★（v2.0）
- 定位：异步在线，不做实时同屏/PVP
- 架构：Godot → Nginx → Fastify API → PG/Redis/对象存储
- 账号/设备/会话/角色槽/云存档冲突面板
- 物品双轨：流通（uid）vs 绑定
- 灵石双轨：流通灵石 vs 绑定灵石
- 拍卖行：一口价/10% 税/48h/邮件发货/幂等
- 面对面交易：报价→锁定→确认→原子交换/3% 税
- 邮件 / 好友 / 私聊 / 排行
- 核心表：accounts/characters/saves/item_instances/wallets/market_listings/mails/trade_sessions/audit_log
- REST/WS API 契约
- 反作弊：服务端权威、账本对账、幂等键、掉落配额、高价值服务端发放
- 离线同步流程 + 离线=绑定规则
- 工程预留（M5 前）：uid/tradeable/InventoryLedger/mock server/OpenAPI
### §20 服务端与移动端 ★
- 交付矩阵：Win exe / Web 站点 / Android APK（+AAB）
- 渲染红线：Compatibility 仅用兼容 Shader；新 Shader 必须真机/Web 验证
- Web 导出：首包 ≤100MB、brotli、分包 pck 二次加载
- 响应头：COOP/COEP/CORP + application/wasm + immutable 缓存
- 手机浏览器适配：横屏锁定/解锁音频/全屏/切后台存读
- 触屏 HUD：左摇杆 + 右滑视角 + 技能 1–4 + 御剑/闪避/交互/锁定/绝技
- 安全区 + 6 点触控 + 自定义布局 + 左手模式
- 移动端红线：720p 30fps、切场景 ≤5s、内存 ≤900MB
- Android：minSdk 24 / arm64-v8a / 横屏 / 仅 INTERNET
- 部署拓扑：Compose 内测 → 小规模上线 → 水平扩展
- Nginx 片段：同域静态 + /api + /ws + 版本软链
- 原子发布与回滚（保留 3 版）、备份 RTO≤2h / RPO≤15min
- 可观测：Prometheus/Grafana/Loki + 对账接入
- CI/CD：lint-data → import → tests → build → smoke → deploy
- 版本兼容：BUILD_ID 强一致、save_ver 向前迁移

## ⑦ 交付物与下一步
### 文档交付
- docs/game-design.md（单一事实来源，v3.0 整合版）
- docs/mindmap.md（Markmap 兼容）
- docs/mindmap.html（离线可交互）
- docs/CHANGELOG.md（里程碑记录）
### 现有工程现状（M0）
- Godot 4.8 可启动；boot.tscn 空 Node（窗口空白属预期）
- autoload 5 个：EventBus/GameState/SaveSystem/SpiritSystem/RealmSystem
- 数据表 4 个：elements/realms/skills/spirit（待升 v3.0）
- 待补：icon.svg、测试运行器、validate_data.gd
### 立即下一步（M0 → M1）
- 补 icon.svg，消除启动 ERROR
- 启动场景加可见 Label，验证渲染链路
- 扩 autoload 与目录骨架
- 写 tests/run_tests.gd + test_runner.gd
- 扩 realms.json 到 22 层 & elements.json 到 10 反应
