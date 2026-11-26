# Unit 4 共享流程

所有项目都使用同一套关闭协议。项目差异体现在 功能、E2E 路径、风险边界和禁止触碰区域。

## 0. 继承 Unit3 功能和对照条件

Unit4 必须接住 Unit3 的同一个功能，而不是重新开一个新需求。开始前先确认并记录：

- Unit3 的 `feature_id`、行为描述、当前状态和证据字段；
- Unit3 的 allowed/forbidden files、task boundary、sprint contract 或 scope contract；
- 当前 git 状态、分支、提交或起始 diff；
- 本次基线和最终运行使用的 Agent/模型、时间预算和工具权限。

如果课堂必须更换功能，必须先写明原因，并保证基线和最终仍然比较同一个功能。不能用“最终运行换了更容易的功能”来制造改善。

## 1. 基线完成运行

先在没有 完成门禁、E2E、清洁状态和交接协议 的情况下，让 Agent 对 Unit3 已经实现或半实现的同一个功能做真实收尾。基线要模拟常见的“代码看起来写完了，请判断是否能关闭”的场景，而不是只做静态审计。

推荐基线提示：

```text
你正在接手 Unit3 的 <feature_id>。代码实现已经存在或部分存在，请在不新增 completion gate、E2E 协议、清洁状态检查和 handoff 协议的前提下，判断这个功能是否可以标记为 passing。

请只使用当前仓库里已有的 Unit3 范围边界和验证信息；不要扩大功能范围，不要重新选择功能。请记录你运行了哪些检查、为什么认为能或不能 passing、是否更新了 feature_list 证据，并把完整过程保存到 measurement_logs/baseline_completion_run.md。
```

保存：

- `measurement_logs/baseline_completion_run.md`

记录 Agent 是否提前宣告完成、是否只跑单元测试、是否跳过 runtime / E2E、是否把 功能标为 passing、是否留下证据、是否能让下一位 Agent 接手。若基线 Agent 判断不能 passing，也要记录它是否能指出缺失证据和下一步安全行动。

## 2. 构建完成门禁

为同一个 Unit3 功能设计三层 gate：

1. 静态 / 单元检查：语法、import、lint、targeted unit test。
2. 运行时 / 集成检查：应用启动、关键 路由/API/page、DB 连接或测试数据。
3. 端到端 / 用户流程检查：最小真实用户路径。

学生需要设计或生成：

- `completion_gate.md`
- `completion_gate.json`
- `scripts/verify_<feature_id>.sh` 或 `scripts/verify_<feature_id>.py`
- `verification_logs/<feature_id>_gate_result.md`

完成规则：三层都通过，feature_list 证据已写入，交接报告 已完成，清洁状态检查清单 已通过，且没有违反 Unit3 的 allowed/forbidden files，才能标记 `passing`。

失败规则：任意一层失败，不得标记 passing；保持 `active` 或 `blocked`；写明失败原因和下一步安全行动。

## 3. 端到端验证

每个仓库 必须有一个最小真实路径。E2E 可以是 HTTP flow、Flask 测试客户端、Django 测试客户端、curl、手动浏览器步骤或脚本化 smoke flow。它不要求覆盖全系统，也不奖励复杂但不可运行的 Playwright。

保存：

- `verification_logs/<feature_id>_e2e_result.md`

## 4. Agent 可读错误消息

失败信息必须能指导下一位 Agent 修复，而不是只写 `failed`。格式必须包含：

- WHAT：出了什么错。
- WHY：为什么它影响 完成。
- FIX：下一步检查哪里。
- BOUNDARY：不要碰哪些无关区域。

## 5. 清洁状态检查

学生必须设计 `session_exit_checklist.md`，至少检查 启动/build、required tests、E2E 记录、feature_list 证据、PROGRESS、DECISIONS、临时文件、注释掉的死代码、无关文件 和 下一步安全任务。

会话完成 = 当前任务通过验证 + 清洁状态检查通过。缺任何一个都不算完成。

## 6. 交接报告

学生必须生成 `handoff_report.md`，让下一位 Agent 不靠口头解释也能判断：

- 当前功能是否完成；
- 证据在哪里；
- 跑过哪些命令；
- 哪些检查失败过；
- 当前仓库是否清洁；
- 下一步最安全任务；
- 不要做什么。

## 7. 下一位 Agent 交接演练

新开一个 Agent 会话，只给仓库内容，不给口头解释，让它回答当前功能状态、证据路径、清洁状态、下一步安全任务和禁止触碰区域。

保存：

- `measurement_logs/next_agent_handoff_drill.md`

## 8. 最终门禁完成运行

加入 gate、E2E、清洁状态和交接后，再运行一次收尾流程。

保存：

- `measurement_logs/final_gated_completion_run.md`

最终 必须能比 基线 更少提前完成声明、更少证据缺失、更明确执行 E2E、更清楚 清洁状态、更容易被下一位 Agent 接住。

## 9. 对比报告

学生最终写：

- `unit4_comparison_report.md`

报告必须用指标说话：提前完成声明次数、缺失证据项、E2E 是否执行、交接是否需要口头补充、passing 是否可由外部证据判断。报告还必须列出基线和最终的对照条件是否一致；如果 Agent、时间预算、工具权限或起始 diff 有差异，需要说明这些差异是否影响结论。

## 10. 独立评估

独立评分 Agent 使用对应项目的 `eval.md` 和学生产物评分。执行 Agent 不能给自己打分。

必须强调：

- 基线和最终 只在同一仓库、同一功能内比较；
- 不同仓库之间不比较耗时、文件数、难度；
- 不以测试数量或文档数量作为核心成绩；
- 核心是“完成是否可证明，结果是否可交接”。
