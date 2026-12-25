# 仓颉图论与树算法专题

- 专题简介: 覆盖 Dijkstra 最短路、分层图、并查集、树上倍增 LCA、拓扑排序与二分图，重点解决仓颉存图方式、手写二叉堆与迭代遍历。
- 覆盖题数: 63 题
- 难度分布: 入门 3 / 普及 8 / 提高 43 / 省选 / NOI 9
- 涵盖标签: 图论, 树, 最短路, 分层图, BFS, DFS, 并查集, LCA, 倍增, 拓扑排序, 拓扑排序计数, 二分图, Kruskal 重构树, 图结构
- 网页版链接: https://competitive.awesomecangjie.com/topics/graph-tree/

图论与树题目在仓颉中实现的关键，在于**选对存图结构**、**补齐堆/队列等基础容器**，以及在大规模链式图上做好栈空间控制。

## 仓颉图论实现要点

- **两种推荐存图方式**：
  - **常规 `Array<ArrayList<Int64>>`**：导入 `std.collection.*`，`Array<ArrayList<Int64>>(n + 1, { _ => ArrayList<Int64>() })` 写法最直观，适合绝大多数 $n, m \le 2 \times 10^5$ 的题；带边权时可分别维护 `to` 与 `wt` 两个平行邻接表，或存编码后的 `(v << 30) | w`。
  - **极速静态邻接表 / 链式前向星**：对常数敏感或百万边规模的题目，直接开固定长度 `head`、`nxt`、`to`、`w` 数组（均为 `Array<Int64>`），零动态扩容开销。
- **Dijkstra 手写最小堆**：仓颉标准库不直接提供 C++ `priority_queue` 风格的竞赛二叉堆，用两个平行数组 `hd`（距离）和 `hn`（节点）写一个 30 行的上浮/下沉最小堆，性能稳且可复用。
- **非递归路径压缩并查集**：用 `while` 循环先找根再二次遍历压平路径，既避免递归爆栈，又比递归 `find` 更快。

## 常见踩坑

1. **链状树爆栈**：在 $n \ge 10^5$ 的树上做深搜时，如果测试数据包含长链，递归 DFS 可能触及栈限制；建议改写为显式数组栈模拟 DFS 序，再按逆序做子树合并。
2. **多测清空开销**：有 $T$ 组小数据时，只清零 `1..n` 范围内的 `head` 或邻接表元素，不要整块重新分配大数组。
3. **无向图双倍边空间**：链式前向星存无向图时，`nxt`、`to`、`w` 必须开到 `2 * m + 5`。

## 精选代表题

- [代码源 #24 [R4F] 交通问题](https://competitive.awesomecangjie.com/dmy/solution/24.md) (入门): 综合建图与手写二叉堆实现 Dijkstra 最短路，展示仓颉无内置优先队列时的标准写法。
- [代码源 #164 [R27D]骑行挑战赛](https://competitive.awesomecangjie.com/dmy/solution/164.md) (提高): 分层图最短路经典题，体现状态打包建图的思路。
- [代码源 #189 [R31D] 连通块](https://competitive.awesomecangjie.com/dmy/solution/189.md) (普及+/提高): 离线前缀/后缀合并结合非递归路径压缩并查集，代码极简稳定。
- [代码源 #249 [R40F] Yet another tree problem](https://competitive.awesomecangjie.com/dmy/solution/249.md) (提高): 树上 DFS 与换根统计代表题，展示仓颉邻接表存树技巧。

## 分组题单

### 最短路与分层图 (11)

Dijkstra、多源与状态拆点分层图最短路。

- [代码源 #24 [R4F] 交通问题](https://competitive.awesomecangjie.com/dmy/solution/24.md) (入门 · 图论/最短路)
- [代码源 #165 [R27E]数字操作](https://competitive.awesomecangjie.com/dmy/solution/165.md) (普及 · BFS/最短路)
- [代码源 #11 [R2E] 路线规划](https://competitive.awesomecangjie.com/dmy/solution/11.md) (提高 · 最短路/状态压缩/图结构)
- [代码源 #72 [R12F] 公交问题](https://competitive.awesomecangjie.com/dmy/solution/72.md) (提高 · 最短路/图结构/离散化)
- [代码源 #164 [R27D]骑行挑战赛](https://competitive.awesomecangjie.com/dmy/solution/164.md) (提高 · 最短路/分层图)
- [代码源 #190 [R31E]翻转](https://competitive.awesomecangjie.com/dmy/solution/190.md) (提高 · 图论/最短路/枚举)
- [代码源 #226 [R37E] 走亲访友](https://competitive.awesomecangjie.com/dmy/solution/226.md) (提高 · 最短路/动态规划/位运算)
- [代码源 #267 [R43E]听取蛙声一片1](https://competitive.awesomecangjie.com/dmy/solution/267.md) (提高 · BFS/最短路/状态)
- [代码源 #291 [R47C]数字与字母](https://competitive.awesomecangjie.com/dmy/solution/291.md) (提高 · 最短路)
- [代码源 #351 [R56D] 轨道网络](https://competitive.awesomecangjie.com/dmy/solution/351.md) (普及+/提高 · 图论/BFS/最短路)
- [代码源 #378 [R60F] 最短路](https://competitive.awesomecangjie.com/dmy/solution/378.md) (普及+/提高 · 最短路/分层图)

### 并查集与连通性 (8)

路径压缩并查集、连通块维护与 Kruskal 重构树。

- [代码源 #577 [R85C]商店](https://competitive.awesomecangjie.com/dmy/solution/577.md) (普及 · 贪心/并查集)
- [代码源 #189 [R31D] 连通块](https://competitive.awesomecangjie.com/dmy/solution/189.md) (普及+/提高 · 并查集)
- [代码源 #254 [R41E]颜色题](https://competitive.awesomecangjie.com/dmy/solution/254.md) (提高 · 并查集/离线/计数)
- [代码源 #272 [R44D]好玩的游戏](https://competitive.awesomecangjie.com/dmy/solution/272.md) (提高 · 构造/并查集)
- [代码源 #449 [R72E] 集群](https://competitive.awesomecangjie.com/dmy/solution/449.md) (提高 · 并查集/排序)
- [代码源 #467 [R75E] 网络重启](https://competitive.awesomecangjie.com/dmy/solution/467.md) (提高+ · 图论/Kruskal 重构树/并查集)
- [代码源 #120 [R20F]构图判树](https://competitive.awesomecangjie.com/dmy/solution/120.md) (提高+/省选- · 树/排序/平衡树)
- [代码源 #135 [R22G]双路径极值差](https://competitive.awesomecangjie.com/dmy/solution/135.md) (NOI · 图论/并查集/Kruskal 重构树)

### 树上算法与 LCA / 倍增 (24)

树的遍历、树上倍增、最近公共祖先（LCA）及树上结构维护。

- [代码源 #35 [R6E] 树上求和](https://competitive.awesomecangjie.com/dmy/solution/35.md) (入门 · 树/换根 DP)
- [代码源 #4 [R1D] 传送](https://competitive.awesomecangjie.com/dmy/solution/4.md) (普及/提高- · 倍增)
- [代码源 #158 [R26E]树上三元组](https://competitive.awesomecangjie.com/dmy/solution/158.md) (普及/提高- · 树/计数)
- [代码源 #196 [R32E] 回文串](https://competitive.awesomecangjie.com/dmy/solution/196.md) (普及+ · 树/位运算/计数)
- [代码源 #424 [R68D] 树的高度](https://competitive.awesomecangjie.com/dmy/solution/424.md) (普及/提高- · 树/树形 DP)
- [代码源 #59 [R10E] 知识点学习2](https://competitive.awesomecangjie.com/dmy/solution/59.md) (提高 · 树/拓扑排序计数/逆元)
- [代码源 #90 [R15F] 树上炸弹](https://competitive.awesomecangjie.com/dmy/solution/90.md) (普及+/提高 · 树/动态规划/树上差分)
- [代码源 #96 [R16F] 知识点学习3](https://competitive.awesomecangjie.com/dmy/solution/96.md) (提高 · 树/拓扑排序计数/树状数组)
- [代码源 #147 [R24F]炮台防御](https://competitive.awesomecangjie.com/dmy/solution/147.md) (提高+ · 树/重心分解/直径)
- [代码源 #171 [R28D]树上路径](https://competitive.awesomecangjie.com/dmy/solution/171.md) (提高 · 树/DFS/哈希)
- [代码源 #195 [R32D]还原树](https://competitive.awesomecangjie.com/dmy/solution/195.md) (提高 · 树/LCA)
- [代码源 #201 [R33D]树加减](https://competitive.awesomecangjie.com/dmy/solution/201.md) (提高 · 树/贪心/DFS)
- [代码源 #203 [R33F]最大边权](https://competitive.awesomecangjie.com/dmy/solution/203.md) (提高 · 树/LCA/倍增)
- [代码源 #221 [R36F]运输线路](https://competitive.awesomecangjie.com/dmy/solution/221.md) (提高+ · 树/树形 DP/路径打包)
- [代码源 #260 [R42E]职位调整](https://competitive.awesomecangjie.com/dmy/solution/260.md) (普及+/提高 · 动态规划/树)
- [代码源 #300 [R48E]采集果子](https://competitive.awesomecangjie.com/dmy/solution/300.md) (提高 · 树/树形 DP/二分答案)
- [代码源 #339 [R54F]可爱的多级括号序列](https://competitive.awesomecangjie.com/dmy/solution/339.md) (提高+ · 组合数学/生成函数/树)
- [代码源 #383 [R61E] 树](https://competitive.awesomecangjie.com/dmy/solution/383.md) (普及+/提高 · 质因子/LCA)
- [代码源 #444 [R71F] 高塔传讯](https://competitive.awesomecangjie.com/dmy/solution/444.md) (普及+/提高 · 树/笛卡尔树/贪心)
- [代码源 #456 [R73F] 无根树](https://competitive.awesomecangjie.com/dmy/solution/456.md) (提高 · 树/LCA（倍增）/差分)
- [代码源 #636 拆桥](https://competitive.awesomecangjie.com/dmy/solution/636.md) (提高 · 树/计数)
- [代码源 #280 [R45F]消失的沙威玛](https://competitive.awesomecangjie.com/dmy/solution/280.md) (省选 · 树/重链剖分/单调栈)
- [代码源 #294 [R47F]消除电荷](https://competitive.awesomecangjie.com/dmy/solution/294.md) (省选 · 树/树状数组/离散化)
- [代码源 #346 [R55F]异或的下传](https://competitive.awesomecangjie.com/dmy/solution/346.md) (省选 · 树/树形 DP/位运算)

### 拓扑排序、二分图与搜索 (13)

DAG 拓扑序、二分图判定及 BFS/DFS 遍历模型。

- [代码源 #619 [R86B]笔记](https://competitive.awesomecangjie.com/dmy/solution/619.md) (入门 · 模拟/BFS)
- [代码源 #184 [R30E] 彩色小球](https://competitive.awesomecangjie.com/dmy/solution/184.md) (普及+/提高 · 拓扑排序/贪心)
- [代码源 #306 [R49D]苹果和香蕉](https://competitive.awesomecangjie.com/dmy/solution/306.md) (提高 · BFS/连通块)
- [代码源 #313 [R50E]数据同步](https://competitive.awesomecangjie.com/dmy/solution/313.md) (提高 · 图论/函数图/拓扑排序)
- [代码源 #340 [R54G]粉刷墙](https://competitive.awesomecangjie.com/dmy/solution/340.md) (提高+ · 图论/二分图/网络流)
- [代码源 #384 [R61F] 图](https://competitive.awesomecangjie.com/dmy/solution/384.md) (普及+/提高 · 补图/二分图/分组背包)
- [代码源 #420 [R67F] 活动2](https://competitive.awesomecangjie.com/dmy/solution/420.md) (提高 · 线段树/BFS)
- [代码源 #479 [R77E] 联络](https://competitive.awesomecangjie.com/dmy/solution/479.md) (提高+ · 图论/BFS)
- [代码源 #487 [R78G] 信标](https://competitive.awesomecangjie.com/dmy/solution/487.md) (提高+ · 基环树/前后缀最小值/二分)
- [代码源 #510 [R80E] 陈列记录](https://competitive.awesomecangjie.com/dmy/solution/510.md) (提高+ · 构造/拓扑排序)
- [代码源 #127 [R21F]二分图计数](https://competitive.awesomecangjie.com/dmy/solution/127.md) (提高+/省选- · 图论/二分图/计数)
- [代码源 #534 [R83E] 顺序](https://competitive.awesomecangjie.com/dmy/solution/534.md) (提高+/省选- · 图论/拓扑排序/贪心)
- [代码源 #640 领礼物](https://competitive.awesomecangjie.com/dmy/solution/640.md) (省选/NOI- · 图论/BFS/二分)

### 综合图论 (7)

- [代码源 #33 [R6C] 分班](https://competitive.awesomecangjie.com/dmy/solution/33.md) (普及- · 模拟/图论)
- [代码源 #442 [R71D] 择邻定向](https://competitive.awesomecangjie.com/dmy/solution/442.md) (普及- · 图论/连通分量/构造)
- [代码源 #141 [R23F]寻路](https://competitive.awesomecangjie.com/dmy/solution/141.md) (提高 · 图论/割点/DFS 树)
- [代码源 #153 [R25F]树上选链](https://competitive.awesomecangjie.com/dmy/solution/153.md) (提高 · 最小费用流/图论)
- [代码源 #273 [R44E]路径数为K](https://competitive.awesomecangjie.com/dmy/solution/273.md) (提高 · 构造/图论/数学)
- [代码源 #301 [R48F]分配权值](https://competitive.awesomecangjie.com/dmy/solution/301.md) (提高 · 矩阵快速幂/图论)
- [代码源 #365 [R58F] 回路](https://competitive.awesomecangjie.com/dmy/solution/365.md) (提高+/省选- · 构造/图论)
