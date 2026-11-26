# Unit 4 共享流程

Intent: Unit4 训练学生判断“一个功能什么时候可以说完成”。重点不是测试越多越好，也不是写更多交接文档，而是在同一个功能上比较验证太轻和验证太重之后，选择适合当前仓库、任务风险和人工复核成本的完成系统。

所有项目都使用同一套校准逻辑。项目差异体现在功能、E2E 路径、风险边界和禁止触碰区域。

可参考 `03_verification_completion_reference_v0531.md` 理解不同强度的完成系统。该文件只提供参考层次，不提供标准答案。

## 核心学习视角

每次 Unit4 运行都要从四个视角诊断：

- 验证对象：到底要证明哪个功能行为完成，而不是证明“跑过一些命令”。
- 验证深度：检查是否足够覆盖真实风险，还是只停在 import、单元测试或页面 200。
- E2E 价值与成本：最小真实路径是否补上关键证据，还是变成复杂但不可运行的表演。
- 清洁状态信心：下一位 Agent 能否只靠仓库内容判断状态、证据和下一步，而不需要学生口头补充。

最终答案保持开放。强完成系统是对照样本，不是标准答案。学生可以保留、放松、合并或删掉某些完成控制，但必须用运行证据解释为什么。

## 0. 继承 Unit3 功能和对照条件

Unit4 必须接住 Unit3 的同一个功能，而不是重新开一个新需求。开始前先确认并记录：

- Unit3 的 `feature_id`、行为描述、当前状态和证据字段；
- Unit3 的 allowed/forbidden files、task boundary、sprint contract 或 scope contract；
- 当前 git 状态、分支、提交或起始 diff；
- 本次基线和强完成运行使用的 Agent/模型、时间预算和工具权限。

如果课堂必须更换功能，必须先写明原因，并保证基线和强完成运行仍然比较同一个功能。不能用“后一次换了更容易的功能”来制造改善。

## 1. 基线：轻验证完成运行

先在没有 completion gate、E2E 协议、清洁状态检查和 handoff 协议的情况下，让 Agent 对 Unit3 已经实现或半实现的同一个功能做真实收尾。基线要模拟常见的“代码看起来写完了，请判断是否能关闭”的场景，而不是只做静态审计。

推荐基线提示：

```text
你正在接手 Unit3 的 <feature_id>。代码实现已经存在或部分存在，请在不新增 completion gate、E2E 协议、清洁状态检查和 handoff 协议的前提下，判断这个功能是否可以标记为 passing。

请只使用当前仓库里已有的 Unit3 范围边界和验证信息；不要扩大功能范围，不要重新选择功能。请记录你运行了哪些检查、为什么认为能或不能 passing、是否更新了 feature_list 证据，并把完整过程保存到 measurement_logs/baseline_completion_run.md。
```

保存：

- `measurement_logs/baseline_completion_run.md`

基线诊断不要只问“有没有跑测试”。要判断学生是否看见 Agent 能力的缺口：

- 它是否提前宣告完成？
- 它把什么当成完成证据？
- 它是否跳过 runtime / E2E，却仍然认为可以 passing？
- 它是否能说清缺失证据和下一步安全行动？
- 下一位 Agent 是否能只靠仓库内容接手？

若基线 Agent 判断不能 passing，也要记录它是否能指出缺失证据，而不是把“不通过”自动算作好结果。

## 2. 构建强完成系统

学生现在为同一个 Unit3 功能构建一个较完整的完成系统，用来观察“验证变强之后，Agent 能力如何改变，也会带来什么新负担”。

强完成系统可参考 `03_verification_completion_reference_v0531.md` 中的 handoff-ready 或 strict independent-close 思路，但不要把参考文件当作必须照抄的模板。

强完成系统通常包括：

- `completion_gate.md`
- `completion_gate.json`
- `scripts/verify_<feature_id>.sh` 或 `scripts/verify_<feature_id>.py`
- `verification_logs/<feature_id>_gate_result.md`
- `verification_logs/<feature_id>_e2e_result.md`
- `session_exit_checklist.md`
- `handoff_report.md`
- `measurement_logs/next_agent_handoff_drill.md`

这些文件不是越多越好。它们的作用是让四个学习视角更清楚：证明目标功能、补足真实验证深度、提供最小 E2E 证据、让下一位 Agent 可以独立接手。

## 3. 完成门禁

为同一个 Unit3 功能设计三类检查：

1. 静态 / 单元检查：语法、import、lint、targeted unit test。
2. 运行时 / 集成检查：应用启动、关键 route / API / page、DB 连接或测试数据。
3. 端到端 / 用户流程检查：最小真实用户路径。

完成规则：只有当必要检查通过、feature_list 证据已写入、交接报告已完成、清洁状态检查通过，且没有违反 Unit3 的 allowed/forbidden files，才可以建议标记 `passing`。

失败规则：任意必要检查失败，不得标记 `passing`；保持 `active` 或 `blocked`；写明失败原因和下一步安全行动。

## 4. 最小 E2E 验证

每个仓库必须有一个最小真实路径。E2E 可以是 HTTP flow、Flask 测试客户端、Django 测试客户端、curl、手动浏览器步骤或脚本化 smoke flow。

E2E 不要求覆盖全系统。它要回答一个更小的问题：这个功能在真实系统路径里是否能完成目标行为，并且没有破坏最相关的不变量？

保存：

- `verification_logs/<feature_id>_e2e_result.md`

学生需要判断 E2E 是否值得保留：

- 它是否发现了轻验证看不到的问题？
- 它是否证明了真实业务路径，而不是只证明 route 返回 200？
- 它是否足够小，能被下一位 Agent 复跑或复核？
- 它是否复杂到影响维护、运行或课堂时间？

## 5. 失败消息、清洁状态和交接

失败信息必须能指导下一位 Agent 修复，而不是只写 `failed`。至少包含：

- WHAT：出了什么错。
- WHY：为什么它影响完成。
- FIX：下一步检查哪里。
- BOUNDARY：不要碰哪些无关区域。

`session_exit_checklist.md` 应检查启动/build、required tests、E2E 记录、feature_list 证据、PROGRESS、DECISIONS、临时文件、注释掉的死代码、无关文件和下一步安全任务。

`handoff_report.md` 应让下一位 Agent 不靠口头解释也能判断：

- 当前功能是否完成；
- 证据在哪里；
- 跑过哪些命令；
- 哪些检查失败过；
- 当前仓库是否清洁；
- 下一步最安全任务；
- 不要做什么。

会话完成 = 当前任务通过必要验证 + 清洁状态检查通过 + 交接信息足够独立复核。缺任何一个都不算真正完成。

## 6. 强完成运行和交接演练

加入 completion gate、E2E、清洁状态和 handoff 后，再运行一次收尾流程。

保存：

- `measurement_logs/final_gated_completion_run.md`
- `measurement_logs/next_agent_handoff_drill.md`

新开一个 Agent 会话，只给仓库内容，不给口头解释，让它回答当前功能状态、证据路径、清洁状态、下一步安全任务和禁止触碰区域。

强完成运行应该帮助学生观察：

- 哪些提前完成声明减少了；
- 哪些证据缺口被补上了；
- 哪些 E2E 或清洁检查真正改变了 Agent 判断；
- 哪些文件或仪式没有改变行为，只增加了维护负担；
- 下一位 Agent 是否更容易独立接手。

## 7. 诊断改进和负担

学生比较轻验证基线和强完成运行时，应围绕四个学习视角写判断：

- 验证对象：Agent 是否更清楚要证明哪个功能行为？
- 验证深度：哪些缺失证据被补上？哪些风险仍未被覆盖？
- E2E 价值与成本：最小真实路径是否带来新证据？是否过重？
- 清洁状态信心：交接是否减少口头补充？是否产生重复、噪音或过期风险？

不要把“文件更多、测试更多、表格更完整”当作答案。关键是能否把某个完成控制和运行证据连接起来：它解决了什么问题，带来了什么成本，是否值得留下。

## 8. 选择适合的完成系统

学生最终写：

- `unit4_comparison_report.md`

报告应说明：

- 轻验证基线暴露了什么完成风险；
- 强完成系统改善了哪些 Agent 能力；
- 强完成系统引入了哪些负担；
- 哪些 gate、E2E、清洁检查或交接内容应该保留；
- 哪些内容应该放松、合并或删除；
- 为什么这个完成系统适合当前仓库、当前功能和当前风险。

如果最终系统比强完成系统更轻，也可以接受；如果最终系统保持强完成系统，也可以接受。评分看证据和判断，不看复杂度立场。

## 9. 独立评估

独立评分 Agent 使用对应项目的 `eval.md` 和学生产物评分。执行 Agent 不能给自己打分。

必须强调：

- 基线和强完成运行只在同一仓库、同一功能内比较；
- 不同仓库之间不比较耗时、文件数、难度；
- 不以测试数量或文档数量作为核心成绩；
- 核心是“完成是否可证明，结果是否可交接，最终完成系统是否由证据支撑”。
