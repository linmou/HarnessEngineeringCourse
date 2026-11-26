# Harness Design 生命周期权衡矩阵

本文从软件开发生命周期出发，分析每个阶段需要的关键技能、AI 与人类各自擅长和薄弱之处、过度依赖任一方的风险，以及 Harness Design 如何弥补能力缺陷。核心观点是：Harness Engineering 不是简单增加文档、规则或测试，而是在 AI 与人类能力之间设计一个可维护、可验证、可交接的工程协作系统。

## 总原则

| 原则 | 含义 |
|---|---|
| AI 擅长局部执行 | AI 适合在明确上下文、明确边界、明确反馈下快速生成、修改、搜索、总结和执行。 |
| 人类擅长系统判断 | 人类拥有跨对话、跨模块的全局视野。要负责定义目标、识别风险、做抽象、判断优先级、资源分配、设计边界和验证真实价值。 |
| Harness 是能力补偿层 | Harness 把人类的全局认知、风险预测、抽象能力、验证标准和治理规则制度化，变成 AI 可以读取和遵守的工程环境。 |
| 每个 Harness 都有代价 | 没有理想的最优设计，只有当下最合适的设计。文档会过时，规则会膨胀，scope 会限制视野，验证会增加成本，权限会降低效率。因此每个设计都必须考虑取舍, 兼顾项目需要、AI能力、人类能力。  |

## 软件开发生命周期中体现 Harness Design

| 生命周期阶段 |  核心能力 | AI 相对擅长 | 人类相对擅长 | 过度依赖 AI 的问题 | 过度依赖人类的问题 | Harness Design 如何弥补能力缺陷 | 工程平衡需要考虑什么 | 体现的人类能力 |
|---|---|---|---|---|---|---|---|---|
| 1. 需求理解与目标定义 | 将模糊需求转为可执行目标，识别真实用户价值，生成初步需求与验收条件 | 能够根据文本生成初步需求、用户故事、验收条件，并发现表面不一致 | 判断真实业务意图；识别隐含约束；决定优先级和范围 | AI 会在需求不完整时自己猜，可能把“搜索”扩展成分页、高亮、排序、全局搜索等不必要功能 | 人类口头补充太多，知识留在脑子里，下一次 Agent 无法复现 | 用 task spec、feature_list、Definition of Done、acceptance criteria 明确行为、范围、验证命令和完成条件 | 需求写太细会限制实现空间；写太粗会导致 Agent 猜测；验收标准必须可执行而非纯主观 | 需求澄清能力；业务判断；优先级判断；把隐性意图外部化的能力 |
| 2. 项目冷启动与仓库导航 | 快速理解系统是什么、怎么运行、核心文件在哪里、当前状态是什么，快速阅读文件、搜索关键词、总结局部文件内容| 判断项目主线；区分核心代码、静态资源、历史遗留、生成文件和噪声 | AI 会读太多无关文件，或被 static/vendor/历史 README 带偏；上下文预算被浪费 | 人类每次口头解释，无法复用，且解释不一致 | 用 AGENTS.md、PROJECT_MAP、RUNBOOK、scope_contract、Bootstrap checklist 作为冷启动路径 | 文档太少导致 Agent 乱猜；文档层级太多导致Agent迷失；文档太细致变成代码本身，失去信息压缩意义, 维护困难。| 全局认知；信息架构设计；合理抽象；预测新 Agent 执行任务需要哪些信息 |
| 3. 架构理解与系统建模 | 理解模块边界、数据模型、业务流、角色权限及关键不变量 | 判断哪些关系是业务核心；识别系统不变量；判断哪些细节无需进入文档 | AI 可能把代码结构总结成流水账，忽略真正影响行为和风险的不变量 | 人类专家知识不写入仓库，导致 Agent 看不到关键架构约定 | 用 DATA_MODEL、ROLE_FLOW、API_MAP、FLOW 文档、TRANSFER_RULES 等专题文档压缩关键结构 | 抽象太粗无法指导行动；抽象太细变成复制代码并容易过时；文档必须帮助导航和风险判断，而不是替代代码 | 系统建模；抽象压缩；识别核心不变量；区分事实、约定和推断 |
| 4. 任务拆分与范围控制 | 拆分大目标为可执行小任务，生成任务列表与步骤 | 判断任务粒度；决定当前只做哪一个；识别 scope creep 风险 | AI 容易 overreach，一次同时改路由、schema、UI、测试、样式和重构，留下半成品 | 人类开发速度不如AI; 手工拆分如果不落到文件，也会导致跨会话会丢失；| 用 WIP=1、feature_list.json、task_boundary.md、sprint_contract.md 明确 active feature、allowed files、forbidden scope、stop condition | 粒度太粗容易overreach；粒度太细管理成本高, 频繁决策、审核消耗宝贵的人类注意力；scope 太窄可能阻止必要修复；scope 太宽导致漂移 | 任务边界设计；工作分解；完成优先级判断；控制复杂度的能力 |
| 5. 风险识别与权限治理 | 识别危险操作与潜在风险，生成安全检查 | 判断业务后果；识别哪些操作需要审批；区分技术动作和组织风险 | AI 可能在没有允许的情况下执行 delete、migration、DB reset、dependency install、upload/mail | 人类审批过多会阻塞效率，人类审批会倦怠；风险规则只靠人记忆无法规模化 | 用 KNOWN_RISKS、permission-matrix、human-approval-flow、forbidden files、no destructive smoke 规范工具和操作边界 | 权限太宽会导致系统级风险；权限太窄会让 Agent 无法完成任务；审批太多会降低自动化价值；人类审核员倦怠后会盲目通过 | 风险预测；治理设计；最小权限原则；安全与效率平衡能力 |
| 6. 实现与代码修改 | 在正确文件中实现功能，保持风格一致，快速迭代 | 判断实现是否符合业务意图、架构方向和长期维护性 | AI 可能局部代码可运行但破坏系统不变量；可能顺手重构或改不相关文件; 代码风格漂移 | 人类手写效率低，容易陷入细节，难以快速探索多个实现方案，多人交接也可能导致代码风格飘逸 | 用 allowed files、coding conventions、focused task trace、diff review、small-step implementation 约束实现路径 | 约束太强会压制 AI 的实现能力；约束太弱会造成 unrelated diff；规则应控制边界而非微操每一行 | 设计实现边界；判断什么该改、什么不该改；维护系统一致性 |
| 7. 验证与测试设计 | 设计静态、运行时、E2E 验证并生成测试 | 判断验证是否覆盖真实业务路径；识别关键不变量；决定最小真实 E2E | AI 容易把语法通过、单元测试通过、页面 200 或 helper 返回当成完成 | 人类手写验证非常耗时，甚至比开发本身更耗时。并且也不一定完备。 | 用 Completion Gate、SMOKE_TEST、E2E checklist、verification_logs、feature_list passing command 外部化完成证据 | 验证太轻是假完成；验证太重维护难；E2E 要真实但最小；不要用复杂但不可运行的测试装饰流程 | 证据设计；人类-AI置信度校准；最小充分验证；业务不变量识别 |
| 8. 失败诊断与反馈设计 | 分析失败层级，快速迭代修复 | 判断根因层级；避免把所有失败归因于模型或代码；设计可操作反馈 | AI 可能修表面错误，绕过测试，或反复在错误层修复 | 人类修复深层错误能力更强，但是也非常消耗时间 | 用 failure attribution log、diagnostic loop、error messages with repair hints、task trace 记录失败层和修复路径 | 反馈太少无法指导 Agent；反馈太长吃上下文；关键 log 可能缺失 | 日志信息设计；Agent失败根因分析；将失败原因转化为 harness 改进的能力 |
| 9. 状态管理与跨会话连续性 | 保留进度、决策理由、验证状态，生成会话日志 | 判断哪些信息必须跨会话保留；区分结果和原因；设计恢复路径 | AI 会失忆；上下文压缩会丢掉“为什么”；新会话重复探索或推翻旧决策 | 人类靠记忆交接，信息也不完整且不可审计 | 用 PROGRESS、DECISIONS、session_handoff、git checkpoint、clean-state checklist 保存可恢复状态 | 影响范围仅作用在下一个对话，故取舍较少，应尽力保证信息压缩无噪音、无损失。  | 信息无损压缩 |
| 10. 协作与交接 | 快速让下一位 Agent/人类接手，生成 handoff 文档| 判断交接是否足够、是否清洁、是否有未解决风险 | AI 可能留下不完整总结、dirty workspace、未说明的失败和临时文件 | 人类交接靠会议或口头说明，成本高且不可复查 | 用 session_handoff.md、clean-state checklist、next safe task、diff summary、verification summary 规范交接 | 交接太简短会断片；交接太长会没人读；必须围绕下一步行动压缩信息 | 交接设计；信息压缩；工程责任感；可维护性判断 |
| 11. 维护与持续改进 | 判断代码和 harness 腐化情况，定期维护文档和规则| 判断哪些规则仍有价值；决定何时优化 harness；识别 doc-code misalignment | AI 倾向于继续添加规则和文档，造成 AGENTS.md 膨胀、漂移 | 人类靠感觉删除可能丢失安全经验； 人类注意力上下文更小， 添加新规则容易导致规则冲突;  人类主观感觉“变好了”，但没有量化证据 | 用 harness debt audit、instruction SNR review、rule source / expiry condition、doc pruning 定期维护 Harness |  代码和Harness 仅仅是在一定条件下的最优解决方案 | 当前限制条件评估； 多目标优化； Harness 评估实验设计;  效果归因 |



## 典型 Harness Artifact 的设计权衡

| Harness Artifact | 弥补的 AI 缺陷 | 如果过度使用会怎样 | 如果缺失会怎样 | 设计平衡 | 体现的人类能力 |
|---|---|---|---|---|---|
| AGENTS.md / CLAUDE.md | 冷启动不知道入口、命令、约束 | 变成 600 行百科全书，吃掉上下文，关键规则被埋没 | 新 Agent 每次重新探索、乱猜、漏掉约束 | 短小、路由导向、只放高优先级信息和链接 | 信息架构；优先级判断；抽象能力 |
| PROJECT_MAP.md | 不知道项目结构和核心路径 | 复制太多文件树，维护成本高 | Agent 被无关目录带偏 | 指向关键路径，不复制完整代码 | 全局认知；导航设计 |
| scope_contract.md | 大仓库视野过宽，容易 scope drift | 过窄会阻止必要发现，造成盲区 | Agent 读全仓库、跨模块乱改 | 明确 in scope / out of scope，并允许记录 out-of-scope discovery | 边界设计；风险判断 |
| DATA_MODEL.md / ROLE_FLOW.md | 不知道业务对象、不变量和权限边界 | 复制 schema 或流程过细，容易过时 | Agent 只看表面 UI/API，破坏深层业务关系 | 只压缩影响决策和验证的模型关系 | 系统建模；不变量识别 |
| KNOWN_RISKS.md | 不知道哪些操作危险 | 风险清单过长导致忽略 | Agent 用 delete/migrate/reset/upload/mail 做普通验证 | 只记录高风险、高频误判、高恢复成本点 | 风险预测；治理意识 |
| feature_list.json | 不知道当前做哪个任务、什么算完成 | 任务过细管理成本高 | 多任务并行、半成品堆积 | 每个 feature 一次会话可完成，有验证命令 | 工作分解；完成定义设计 |
| task_boundary.md / sprint_contract.md | 缺少停止条件和 allowed files | 约束过死，真实依赖无法处理 | 顺手重构、跨文件漂移 | 当前任务只允许必要改动，其他发现进 backlog | 边界设定；复杂度控制 |
| permission-matrix.md | 不懂工具调用的业务后果 | approval 太多导致效率低 | DB、schema、配置、删除等高风险操作失控 | allowed / approval / forbidden 三层 | 最小权限设计；安全效率平衡 |
| SMOKE_TEST.md | 不知道最小安全验证路径 | smoke 太重或依赖太多，无法稳定执行 | 用破坏性操作测试，或完全不验证 | 最小、真实、低副作用 | 验证设计；运行路径抽象 |
| Completion Gate | 过早宣布完成、自评过度乐观 | 门禁太重，低风险任务也变慢 | 假完成、漏 runtime/E2E | 按风险选择静态、运行时、E2E 层级 | 质量标准；置信度校准 |
| logs/agent-runs | 执行过程黑箱，无法复盘 | 记录过细没人读 | 不知道为什么改、验证了什么、跳过了什么 | 记录决策、命令、diff、验证和阻塞 | 可观测性设计；复盘能力 |
| session_handoff.md | 跨会话失忆 | 总结太长、重复聊天记录 | 新 Agent 重新探索、误判状态 | 压缩当前状态、证据、阻塞、下一步 | 交接设计；状态筛选 |
| harness debt audit | 文档和规则会腐化 | 过度清理可能丢经验 | 文档膨胀、冲突、过时 | 定期删改合并，规则有来源和过期条件 | 演化维护；删减判断 |


# 改良当前的单元练习
目的: 除了让学生了解当前 harness engineering 的通用方案, 也应当让学生理解 harness design 存在着不同的取舍。 同时帮助学生掌握人类程序员所需要的核心能力，以应对后续技术的不断发展导致的知识过期。

## Harness Design Tradeoff Practise 
当前的项目练习主要解决的是有和无的区别。 有时候过度设计也会带来问题， 学生有余力应当体会过度设计带来的潜在问题。

我的想法：
    学生能看到 eval 分为两部分：harness 完整度 + harness 有效度 

    Harness 完整度: 测量项目中是不是存在必备的 harness 元件，harness 原件的组成部分是否完备。
    harness 有效度: 测量 agent 能否使用 harness 完成既定目标， 并且没有长期隐患。 

    优点：学生就能体会到 ，Harness 完整度提高, 但是有效度下降。
    缺点：对于基础薄弱的同学， 过于复杂。harness 有效度很难评估。 

各单元学习的设计取舍：
    Unit2 :
    - 文档一整块 vs 文档太破碎
    - 信息过于简略 vs 信息无压缩

    Unit3 :
    - 任务太粗 vs 任务太碎
    - scope 太宽 vs scope 太窄
    - 权限太宽 vs 权限太窄
    - trace 不够 vs trace 噪音太多

    Unit4 :
    - 验证太轻 vs 验证太重
    - E2E 缺失 vs E2E 过度
    - clean state 缺失 vs 退出检查仪式化

## 思维反刍与能力内化
练习增加一个反思阶段， “描述和对比不同的 harness design 的效果，总结效果不同的原因， 给出有效证据和理论， 欢迎反复实验。“

评分标准

| Dimension | A | B | C | D |
|---|---|---|---|---|
| Hypothesis | 明确预测指标和机制 | 有预测但机制弱 | 泛泛说会变差 | 没有预测 |
| Evidence |  对照充分，引用日志/diff/eval | 有对照但证据不完整 | 主要主观描述 | 无证据 |
| Tradeoff Diagnosis | 能说清收益、成本、边界条件 | 能说出主要成本 | 只说“太多不好” | 无分析 |
| Recovery | 能提出 balanced redesign | 有部分修正 | 只说删掉 | 无修正 |
| Reflection | 转化成可迁移原则 | 有具体经验 | 泛泛感想 | 无内化 |