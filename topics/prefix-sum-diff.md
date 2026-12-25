# 仓颉前缀和与差分专题

- 专题简介: 覆盖一维/二维前缀和、前后缀最值分解、离线差分与树上差分等高频预处理技巧，整理仓颉 1-indexed 扁平数组设计与防溢出经验。
- 覆盖题数: 72 题
- 难度分布: 入门 8 / 普及 22 / 提高 39 / 省选 / NOI 3
- 涵盖标签: 前缀和, 二维前缀和, 前缀和优化, 后缀和, 前缀最值, 前后缀最小值, 差分, 差分数组, 树上差分
- 网页版链接: https://competitive.awesomecangjie.com/topics/prefix-sum-diff/

前缀和与差分是把 $O(nq)$ 暴力区间操作压到 $O(n + q)$ 的最常用基础工具。在仓颉中写这类高频预处理代码时，合理的数组布局与边界预留能让代码既简洁又快。

## 仓颉实现要点

- **统一采用 1-indexed 预留位**：开长度为 `n + 1` 的 `Array<Int64>(n + 1, { _ => 0 })`（`s[0] = 0`），查询 `[l, r]` 时直接写 `s[r] - s[l - 1]`，彻底避免 `l == 0` 的特判分支。
- **二维前缀和 / 差分展平为一维数组**：规模到 $2000 \times 2000$ 以上时，用 `Array<Int64>(rows * cols, { _ => 0 })` 配合 `i * cols + j` 访问，省去上千个内层 `Array` 对象分配，缓存局部性与耗时都明显优于二维嵌套数组。
- **树上差分规避深栈**：在大规模树上差分或自顶向下累加标记时，可用链式前向星（`head` / `to` / `nxt` 一维数组）配合 BFS 序迭代传播，避免深度退化成链时的递归栈溢出；若计数范围可控，大表格改用 `Int32` 可将内存减半。

## 常见踩坑

1. **前缀和累加溢出**：即使原数组元素仅 $10^9$，长度为 $10^5$ 的前缀和也会达到 $10^{14}$，必须使用 `Int64`（不要用 `Int32`）。
2. **差分右端点 `r + 1` 越界**：一维差分至少开到 `n + 2`（二维开到 `(n + 2) * (m + 2)`），确保 `diff[r + 1] -= v` 永远不需要再判断 `r + 1 <= n`。
3. **同余前缀和遇到负数**：若数组中存在负数，前缀和取模可能得到负余数；做哈希或数组桶统计前务必规范化为 `((s % k) + k) % k`。

## 精选代表题

- [代码源 #51 [R9C] k倍数区间](https://competitive.awesomecangjie.com/dmy/solution/51.md) (普及-): 前缀和同余计数经典题，展示 $O(n)$ 扫描配合 `Array<Int64>` 桶统计的简洁写法。
- [代码源 #38 [R7B] 炸弹](https://competitive.awesomecangjie.com/dmy/solution/38.md) (普及-): 按行展开的二维差分应用，适合练习离线区间加与前缀和还原。
- [代码源 #53 [R9E] 炸弹2](https://competitive.awesomecangjie.com/dmy/solution/53.md) (提高): 曼哈顿菱形转斜坐标 `(i + j, i - j)` 二维前缀和，演示坐标平移与 $O(1)$ 矩形求和。
- [代码源 #90 [R15F] 树上炸弹](https://competitive.awesomecangjie.com/dmy/solution/90.md) (普及+/提高): 树上差分结合 BFS 序自顶向下传播，示范扁平一维 `Array<Int32>` 与链式前向星控内存技巧。

## 分组题单

### 一维与二维前缀和 (50)

一维/二维前缀和预处理、$O(1)$ 区间求和以及同余计数优化。

- [代码源 #22 [R4D] 排队问题](https://competitive.awesomecangjie.com/dmy/solution/22.md) (入门 · 排序/前缀和)
- [代码源 #23 [R4E] 区间异或和](https://competitive.awesomecangjie.com/dmy/solution/23.md) (入门 · 位运算/前缀和)
- [代码源 #154 [R26A]最高积分](https://competitive.awesomecangjie.com/dmy/solution/154.md) (入门 · 模拟/前缀和)
- [代码源 #324 [R52C] REC](https://competitive.awesomecangjie.com/dmy/solution/324.md) (入门 · 模拟/前缀和)
- [代码源 #374 [R60B] 均摊](https://competitive.awesomecangjie.com/dmy/solution/374.md) (入门 · 前缀和)
- [代码源 #586 计数器校准](https://competitive.awesomecangjie.com/dmy/solution/586.md) (入门 · 二分/前缀和)
- [代码源 #589 睡了多久](https://competitive.awesomecangjie.com/dmy/solution/589.md) (入门 · 二分/前缀和)
- [代码源 #51 [R9C] k倍数区间](https://competitive.awesomecangjie.com/dmy/solution/51.md) (普及- · 前缀和)
- [代码源 #88 [R15D] 二维异或和](https://competitive.awesomecangjie.com/dmy/solution/88.md) (普及/提高- · 位运算/前缀和/按位计数)
- [代码源 #241 [R39E]子序列计数](https://competitive.awesomecangjie.com/dmy/solution/241.md) (普及+ · 动态规划/前缀和)
- [代码源 #245 [R40B] Yet another sequence problem](https://competitive.awesomecangjie.com/dmy/solution/245.md) (普及- · 前缀和/枚举)
- [代码源 #247 [R40D] Yet another ICPC problem](https://competitive.awesomecangjie.com/dmy/solution/247.md) (普及/提高- · 排序/前缀和)
- [代码源 #331 [R53D] 数组积](https://competitive.awesomecangjie.com/dmy/solution/331.md) (普及- · 贪心/前缀和/排序)
- [代码源 #356 [R57C] RhythmName](https://competitive.awesomecangjie.com/dmy/solution/356.md) (普及/提高- · 数学/前缀和)
- [代码源 #370 [R59E] 01序列](https://competitive.awesomecangjie.com/dmy/solution/370.md) (中等 · 前缀和/组合计数)
- [代码源 #375 [R60C] 加](https://competitive.awesomecangjie.com/dmy/solution/375.md) (普及 · 枚举/前缀和)
- [代码源 #381 [R61C] 灯](https://competitive.awesomecangjie.com/dmy/solution/381.md) (普及 · 枚举/前缀和)
- [代码源 #405 [R65C] 登山](https://competitive.awesomecangjie.com/dmy/solution/405.md) (普及- · 前缀和)
- [代码源 #465 [R75C] 站点](https://competitive.awesomecangjie.com/dmy/solution/465.md) (普及 · 前缀和/差分)
- [代码源 #521 [R81C] 取餐](https://competitive.awesomecangjie.com/dmy/solution/521.md) (普及- · 差分/前缀和)
- [代码源 #530 [R82E] 计算器](https://competitive.awesomecangjie.com/dmy/solution/530.md) (普及 · 前缀和/数学)
- [代码源 #582 雪橇出发](https://competitive.awesomecangjie.com/dmy/solution/582.md) (普及- · 二分/贪心/前缀和)
- [代码源 #583 水族箱加水](https://competitive.awesomecangjie.com/dmy/solution/583.md) (普及- · 二分/前缀和)
- [代码源 #18 [R3F] 平均数和](https://competitive.awesomecangjie.com/dmy/solution/18.md) (提高 · 树状数组/离散化/前缀和)
- [代码源 #53 [R9E] 炸弹2](https://competitive.awesomecangjie.com/dmy/solution/53.md) (提高 · 二维前缀和/坐标变换/曼哈顿距离)
- [代码源 #99 [R17C]投票分组2](https://competitive.awesomecangjie.com/dmy/solution/99.md) (提高 · 前缀和/数论)
- [代码源 #126 [R21E]物品移动](https://competitive.awesomecangjie.com/dmy/solution/126.md) (提高 · 前缀和/二分/模拟)
- [代码源 #157 [R26D]美食节](https://competitive.awesomecangjie.com/dmy/solution/157.md) (提高 · 前缀和/二分)
- [代码源 #167 [R27G] 山峰](https://competitive.awesomecangjie.com/dmy/solution/167.md) (提高 · 动态规划/计数/前缀和)
- [代码源 #179 [R29F] 好树](https://competitive.awesomecangjie.com/dmy/solution/179.md) (提高 · 树形 DP/前缀和)
- [代码源 #191 [R31F]矩形求和2](https://competitive.awesomecangjie.com/dmy/solution/191.md) (提高+ · 位运算/前缀和/分治)
- [代码源 #200 [R33C]数组加减](https://competitive.awesomecangjie.com/dmy/solution/200.md) (提高 · 数据结构/前缀和)
- [代码源 #202 [R33E]表达式求和](https://competitive.awesomecangjie.com/dmy/solution/202.md) (提高+ · 组合数学/计数/前缀和)
- [代码源 #207 [R34D]完美字符串](https://competitive.awesomecangjie.com/dmy/solution/207.md) (提高 · 前缀和/哈希)
- [代码源 #224 [R37C]云朵](https://competitive.awesomecangjie.com/dmy/solution/224.md) (提高 · 前缀和/枚举)
- [代码源 #239 [R39C]网格求和](https://competitive.awesomecangjie.com/dmy/solution/239.md) (提高 · 前缀和)
- [代码源 #258 [R42C]神奇宝箱](https://competitive.awesomecangjie.com/dmy/solution/258.md) (提高 · 数学/等比数列/前缀和)
- [代码源 #271 [R44C]贺卡](https://competitive.awesomecangjie.com/dmy/solution/271.md) (提高 · 前缀和)
- [代码源 #352 [R56E] 移位和](https://competitive.awesomecangjie.com/dmy/solution/352.md) (普及+/提高 · 数学/前缀和)
- [代码源 #369 [R59D] 数组查询](https://competitive.awesomecangjie.com/dmy/solution/369.md) (普及+/提高 · 前缀和/位运算)
- [代码源 #395 [R63E] 这是一个01串题2](https://competitive.awesomecangjie.com/dmy/solution/395.md) (普及+/提高 · 贪心/前缀和)
- [代码源 #408 [R65F] lcp计数](https://competitive.awesomecangjie.com/dmy/solution/408.md) (提高 · 动态规划/前缀和)
- [代码源 #472 [R76D] 检修顺序](https://competitive.awesomecangjie.com/dmy/solution/472.md) (提高 · 贪心/前缀和)
- [代码源 #486 [R78F] 归零](https://competitive.awesomecangjie.com/dmy/solution/486.md) (提高+ · 前缀和/树状数组/离散化)
- [代码源 #514 [R80C] 删除球](https://competitive.awesomecangjie.com/dmy/solution/514.md) (普及+/提高 · 前缀和/枚举)
- [代码源 #515 [R80D] 三元组计数](https://competitive.awesomecangjie.com/dmy/solution/515.md) (普及+/提高 · 枚举/前缀和/计数)
- [代码源 #549 排列与不等号](https://competitive.awesomecangjie.com/dmy/solution/549.md) (提高 · 前缀和优化/动态规划)
- [代码源 #621 [R86D]抽牌](https://competitive.awesomecangjie.com/dmy/solution/621.md) (提高 · 动态规划/概率/前缀和)
- [代码源 #640 领礼物](https://competitive.awesomecangjie.com/dmy/solution/640.md) (省选/NOI- · 图论/BFS/二分)
- [代码源 #644 网格拍照](https://competitive.awesomecangjie.com/dmy/solution/644.md) (提高+/省选- · 动态规划/前缀和)

### 一维、二维与树上差分 (17)

离线区间加减、斜坐标差分以及结合 LCA/祖先链的树上差分。

- [代码源 #38 [R7B] 炸弹](https://competitive.awesomecangjie.com/dmy/solution/38.md) (普及- · 差分/模拟)
- [代码源 #317 [R51C] 电脑蓝屏](https://competitive.awesomecangjie.com/dmy/solution/317.md) (普及- · 差分/排序)
- [代码源 #387 [R62C] 机器人巡逻](https://competitive.awesomecangjie.com/dmy/solution/387.md) (普及 · 模拟/差分)
- [代码源 #393 [R63C] 这是一个01串题1](https://competitive.awesomecangjie.com/dmy/solution/393.md) (普及 · 贪心/差分数组)
- [代码源 #448 [R72D] 过滤](https://competitive.awesomecangjie.com/dmy/solution/448.md) (普及/提高- · 差分/回文)
- [代码源 #603 长高的花圃](https://competitive.awesomecangjie.com/dmy/solution/603.md) (普及 · 贪心/差分)
- [代码源 #90 [R15F] 树上炸弹](https://competitive.awesomecangjie.com/dmy/solution/90.md) (普及+/提高 · 树/动态规划/树上差分)
- [代码源 #141 [R23F]寻路](https://competitive.awesomecangjie.com/dmy/solution/141.md) (提高 · 图论/割点/DFS 树)
- [代码源 #172 [R28E]最多好串](https://competitive.awesomecangjie.com/dmy/solution/172.md) (提高 · 字符串/枚举/差分)
- [代码源 #285 [R46E]机器](https://competitive.awesomecangjie.com/dmy/solution/285.md) (提高 · 差分/树状数组/逆向递推)
- [代码源 #287 [R46F]环操作](https://competitive.awesomecangjie.com/dmy/solution/287.md) (提高 · 贪心/中位数/差分)
- [代码源 #305 [R49C]调整亮度](https://competitive.awesomecangjie.com/dmy/solution/305.md) (提高 · 差分)
- [代码源 #337 [R54D]取模加和交换](https://competitive.awesomecangjie.com/dmy/solution/337.md) (提高 · 排序/双指针/差分)
- [代码源 #456 [R73F] 无根树](https://competitive.awesomecangjie.com/dmy/solution/456.md) (提高 · 树/LCA（倍增）/差分)
- [代码源 #484 [R78D] 摄影](https://competitive.awesomecangjie.com/dmy/solution/484.md) (普及+/提高 · 差分/离散化)
- [代码源 #623 [R86F]跨界值](https://competitive.awesomecangjie.com/dmy/solution/623.md) (提高 · 扫描线/线段树/差分)
- [代码源 #638 联动灯组](https://competitive.awesomecangjie.com/dmy/solution/638.md) (省选/NOI- · 位运算/贪心/差分)

### 前后缀最值与分解 (5)

预处理前缀与后缀极值，将双侧约束拆解为 $O(1)$ 查表。

- [代码源 #441 [R71C] 区间校温](https://competitive.awesomecangjie.com/dmy/solution/441.md) (入门 · 枚举/前缀最值)
- [代码源 #47 [R8E] 区间MEX](https://competitive.awesomecangjie.com/dmy/solution/47.md) (提高 · MEX/前缀最值)
- [代码源 #78 [R13F] 答题比赛](https://competitive.awesomecangjie.com/dmy/solution/78.md) (提高 · 动态规划/单调队列/前缀最值)
- [代码源 #487 [R78G] 信标](https://competitive.awesomecangjie.com/dmy/solution/487.md) (提高+ · 基环树/前后缀最小值/二分)
- [代码源 #574 书签](https://competitive.awesomecangjie.com/dmy/solution/574.md) (提高 · 字符串/枚举/后缀和)
