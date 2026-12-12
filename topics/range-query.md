# 仓颉区间数据结构专题（线段树 / 树状数组 / ST 表）

- 专题简介: 覆盖线段树、懒标记、树状数组、ST 表、离线查询与离散化等区间维护算法，提供仓颉扁平数组表示、位运算与常数优化经验。
- 覆盖题数: 52 题
- 难度分布: 入门 1 / 普及 3 / 提高 38 / 省选 / NOI 10
- 涵盖标签: 线段树, 懒标记, 树状数组, 稀疏表, 平衡树, 分块, 莫队, 离散化, 离线, 离线查询, 扫描线, 逆序对
- 网页版链接: https://competitive.awesomecangjie.com/topics/range-query/

区间查询与动态维护是算法竞赛的高频核心模块。在仓颉 1.0.5 下编写线段树、树状数组与离线算法时，扁平化内存布局对运行时间影响极大。

## 仓颉实现要点

- **优先用扁平基础数组代替节点对象数组**：写线段树时，尽量拆成多个平行的 `Array<Int64>`（如 `sum`、`lazy`），或者只在确实需要时定义值类型 `struct`；相比创建几十万个引用型 `class` 节点，平行数组能大幅降低分配与 GC 压力。
- **树状数组写法极简高效**：低位操作 `i & (-i)` 在 `Int64` 上直接可用；当值域在 $10^6 \sim 5 \times 10^6$ 时，配合 `Array<Int64>` 静态开表与树状数组倍增二分（从最高二次幂逐位试探），常比动态线段树快一倍以上。
- **离散化模板**：利用 `import std.sort.*` 对副本数组调用 `sort(xs)` 后线性去重，再用下标二分查找映射到 `1..m`，即可无缝接入树状数组或权值线段树。

## 常见踩坑

1. **线段树开 `4 * n` 空间**：递归式线段树仍需保证至少 `4 * n + 5` 长度；若采用迭代式 ZKW 线段树，可把 `sz` 向上扩充到不小于 `n` 的最小 $2^k$，只开 `2 * sz` 长度。
2. **中点计算防误写**：在区间二分 `mid = (l + r) / 2`（区间下标均为非负整数时等价于 `(l + r) >> 1`）中，确保左右边界合法，避免空区间死递归。
3. **值域较大时谨慎使用 `UInt32`**：计数数组若仅存非负小整数可用 `Array<UInt32>` 减半内存，但遇到带符号差分或求和可能超 $2^{32}-1$ 时务必切回 `Int64`。

## 精选代表题

- [代码源 #12 [R2F] 带修求和](https://competitive.awesomecangjie.com/dmy/solution/12.md) (提高): 树状数组经典进阶题，展示 `i & (-i)` 低位操作与树状数组上倍增二分。
- [代码源 #18 [R3F] 平均数和](https://competitive.awesomecangjie.com/dmy/solution/18.md) (提高): 坐标离散化 + 树状数组统计区间均值问题，仓颉数组写法的标准范例。
- [代码源 #60 [R10F] 数字修改](https://competitive.awesomecangjie.com/dmy/solution/60.md) (提高): 线段树维护仿射变换，演示扁平数组下标与元组返回值 `(Int64, Int64)`。
- [代码源 #215 [R35F]最小逆序对](https://competitive.awesomecangjie.com/dmy/solution/215.md) (提高): 结合贪心与树状数组/线段树求最小逆序对的典型应用。

## 分组题单

### 线段树与懒标记 (20)

支持区间维护、信息合并与懒标记下传的通用区间树结构。

- [代码源 #264 [R43B]序列(Easy ver.)](https://competitive.awesomecangjie.com/dmy/solution/264.md) (普及 · 线段树/区间查询)
- [代码源 #438 [R70F] 锚点](https://competitive.awesomecangjie.com/dmy/solution/438.md) (普及/提高- · 单调栈/离线/线段树)
- [代码源 #60 [R10F] 数字修改](https://competitive.awesomecangjie.com/dmy/solution/60.md) (提高 · 线段树/仿射变换/模运算)
- [代码源 #194 [R32C]奇偶更新](https://competitive.awesomecangjie.com/dmy/solution/194.md) (提高 · 模拟/懒标记)
- [代码源 #209 [R34F] 子串数量](https://competitive.awesomecangjie.com/dmy/solution/209.md) (提高+ · 字符串/线段树/树状数组)
- [代码源 #215 [R35F]最小逆序对](https://competitive.awesomecangjie.com/dmy/solution/215.md) (提高 · 逆序对/树状数组/线段树)
- [代码源 #232 [R38D]MINIMEX](https://competitive.awesomecangjie.com/dmy/solution/232.md) (提高 · 稀疏表/线段树/离线)
- [代码源 #242 [R39F]相似数组](https://competitive.awesomecangjie.com/dmy/solution/242.md) (提高 · 线段树/二分/滑动窗口)
- [代码源 #261 [R42F]数组操作](https://competitive.awesomecangjie.com/dmy/solution/261.md) (提高 · 线段树/懒标记)
- [代码源 #333 [R53F] LCM](https://competitive.awesomecangjie.com/dmy/solution/333.md) (提高 · 数论/离线查询/线段树)
- [代码源 #359 [R57F] YourName](https://competitive.awesomecangjie.com/dmy/solution/359.md) (提高 · 线段树/贪心)
- [代码源 #402 [R64F] 购买](https://competitive.awesomecangjie.com/dmy/solution/402.md) (普及+/提高 · 线段树)
- [代码源 #414 [R66F] 集训](https://competitive.awesomecangjie.com/dmy/solution/414.md) (普及+/提高 · 线段树/组合数学)
- [代码源 #420 [R67F] 活动2](https://competitive.awesomecangjie.com/dmy/solution/420.md) (提高 · 线段树/BFS)
- [代码源 #462 [R74F] 编号筛选装置](https://competitive.awesomecangjie.com/dmy/solution/462.md) (提高+ · 排列/单调性/线段树)
- [代码源 #493 [R79F] 展品](https://competitive.awesomecangjie.com/dmy/solution/493.md) (提高+ · 线段树/思维)
- [代码源 #623 [R86F]跨界值](https://competitive.awesomecangjie.com/dmy/solution/623.md) (提高 · 扫描线/线段树/差分)
- [代码源 #114 [R19F]操作序列](https://competitive.awesomecangjie.com/dmy/solution/114.md) (提高+/省选- · 线段树/离线/贪心)
- [代码源 #295 [R47G]收藏](https://competitive.awesomecangjie.com/dmy/solution/295.md) (省选 · 平衡树/懒标记)
- [代码源 #347 [R55G]数数场](https://competitive.awesomecangjie.com/dmy/solution/347.md) (省选 · 动态规划/矩阵/线段树)

### 树状数组与逆序对 (16)

轻量单点修改、前缀求和、树状数组二分与逆序对统计。

- [代码源 #362 [R58C] 猴子排序](https://competitive.awesomecangjie.com/dmy/solution/362.md) (入门 · 模拟/逆序对)
- [代码源 #12 [R2F] 带修求和](https://competitive.awesomecangjie.com/dmy/solution/12.md) (提高 · 树状数组/二分)
- [代码源 #18 [R3F] 平均数和](https://competitive.awesomecangjie.com/dmy/solution/18.md) (提高 · 树状数组/离散化/前缀和)
- [代码源 #96 [R16F] 知识点学习3](https://competitive.awesomecangjie.com/dmy/solution/96.md) (提高 · 树/拓扑排序计数/树状数组)
- [代码源 #160 [R26G]交换区间](https://competitive.awesomecangjie.com/dmy/solution/160.md) (提高 · 莫队/树状数组/逆序对)
- [代码源 #221 [R36F]运输线路](https://competitive.awesomecangjie.com/dmy/solution/221.md) (提高+ · 树/树形 DP/路径打包)
- [代码源 #285 [R46E]机器](https://competitive.awesomecangjie.com/dmy/solution/285.md) (提高 · 差分/树状数组/逆向递推)
- [代码源 #302 [R48G]子集求和](https://competitive.awesomecangjie.com/dmy/solution/302.md) (提高 · 组合数学/数据结构/离线)
- [代码源 #307 [R49E]三元逆序对](https://competitive.awesomecangjie.com/dmy/solution/307.md) (提高 · 组合数学/逆序对)
- [代码源 #396 [R63F] 这是一个01串题3](https://competitive.awesomecangjie.com/dmy/solution/396.md) (普及+/提高 · 贪心/离线查询/树状数组)
- [代码源 #400 [R64D] 路灯](https://competitive.awesomecangjie.com/dmy/solution/400.md) (普及+/提高 · 树状数组/离散化)
- [代码源 #486 [R78F] 归零](https://competitive.awesomecangjie.com/dmy/solution/486.md) (提高+ · 前缀和/树状数组/离散化)
- [代码源 #580 [R85F]峰](https://competitive.awesomecangjie.com/dmy/solution/580.md) (提高 · 动态规划/树状数组/计数)
- [代码源 #128 [R21G]期望排名](https://competitive.awesomecangjie.com/dmy/solution/128.md) (提高+/省选- · 概率/数学期望/离线)
- [代码源 #294 [R47F]消除电荷](https://competitive.awesomecangjie.com/dmy/solution/294.md) (省选 · 树/树状数组/离散化)
- [代码源 #308 [R49F]集合](https://competitive.awesomecangjie.com/dmy/solution/308.md) (省选 · 数据结构/树状数组/位运算)

### ST 表、分块与平衡树 (8)

静态 RMQ 稀疏表、根号分治与有序集合维护。

- [代码源 #42 [R7F] 连续区间](https://competitive.awesomecangjie.com/dmy/solution/42.md) (提高 · 分块/众数/离线)
- [代码源 #54 [R9F] 硬币问题](https://competitive.awesomecangjie.com/dmy/solution/54.md) (提高 · 背包/计数/分块)
- [代码源 #203 [R33F]最大边权](https://competitive.awesomecangjie.com/dmy/solution/203.md) (提高 · 树/LCA/倍增)
- [代码源 #279 [R45E]复生的沙威玛](https://competitive.awesomecangjie.com/dmy/solution/279.md) (提高 · 博弈论/稀疏表/区间最值)
- [代码源 #626 拿牌](https://competitive.awesomecangjie.com/dmy/solution/626.md) (提高 · 博弈论/单调栈/稀疏表)
- [代码源 #120 [R20F]构图判树](https://competitive.awesomecangjie.com/dmy/solution/120.md) (提高+/省选- · 树/排序/平衡树)
- [代码源 #243 [R39G]数字](https://competitive.awesomecangjie.com/dmy/solution/243.md) (省选 · 贪心/数据结构/平衡树)
- [代码源 #518 [R81G] 展板](https://competitive.awesomecangjie.com/dmy/solution/518.md) (提高+/省选- · 字符串/数论/平衡树)

### 离线查询、离散化与扫描线 (8)

排序离散化坐标、莫队与离线按时间/右端点回答查询。

- [代码源 #622 [R86E]路灯](https://competitive.awesomecangjie.com/dmy/solution/622.md) (普及 · 扫描线/排序)
- [代码源 #72 [R12F] 公交问题](https://competitive.awesomecangjie.com/dmy/solution/72.md) (提高 · 最短路/图结构/离散化)
- [代码源 #106 [R18D]联想](https://competitive.awesomecangjie.com/dmy/solution/106.md) (提高 · 离线/排序/链表)
- [代码源 #152 [R25E]生成树](https://competitive.awesomecangjie.com/dmy/solution/152.md) (提高 · 最小生成树/离线查询)
- [代码源 #254 [R41E]颜色题](https://competitive.awesomecangjie.com/dmy/solution/254.md) (提高 · 并查集/离线/计数)
- [代码源 #277 [R45C]会议和沙威玛](https://competitive.awesomecangjie.com/dmy/solution/277.md) (提高 · 离散化)
- [代码源 #484 [R78D] 摄影](https://competitive.awesomecangjie.com/dmy/solution/484.md) (普及+/提高 · 差分/离散化)
- [代码源 #274 [R44F] 事事顺](https://competitive.awesomecangjie.com/dmy/solution/274.md) (提高+/省选- · 数论/质因数分解/莫队)
