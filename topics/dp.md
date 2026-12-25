# 仓颉动态规划（DP）专题

- 专题简介: 汇总线性 DP、背包、树形/换根 DP、区间 DP 与数位/状压 DP 等高频模型，整理仓颉语言的多维数组分配、迭代转树与溢出规避要点。
- 覆盖题数: 119 题
- 难度分布: 入门 11 / 普及 23 / 提高 78 / 省选 / NOI 7
- 涵盖标签: 动态规划, 线性 DP, 树形 DP, 区间 DP, 数位 DP, 换根 DP, 背包, 背包 DP, 完全背包, 状压 DP, 单调队列优化 DP, 差分优化 DP, 环形 DP, 递推
- 网页版链接: https://competitive.awesomecangjie.com/topics/dp/

在仓颉（Cangjie）中编写动态规划，算法模型本身与 C++ 一致，但状态表初始化、嵌套数组开销和整数取模边界决定了代码是否能稳过时限与空限。

## 仓颉 DP 写法要点

- **状态数组初始化**：一维表常用 `Array<Int64>(n + 1, { _ => 0 })`；二维表可写 `Array<Array<Int64>>(n + 1, { _ => Array<Int64>(m + 1, { _ => -1 }) })`。若第二维是固定小常数或需要极致缓存局部性，把二维拍平成一维 `Array<Int64>((n + 1) * stride, { _ => 0 })` 能显著减少内层数组对象分配。
- **滚动数组与空间优化**：线性 DP 或 01 背包尽量复用一维数组或交替使用 `cur` / `nxt` 两个数组，避免在 $O(n)$ 轮转移中反复分配新 `Array`。
- **树形 DP 的迭代与存图**：节点数到 $10^5$ 级别时，可用 `Array<ArrayList<Int64>>` 存邻接表（导入 `std.collection.*`）；在树较深（链状退化）时，优先用 BFS 拓扑序/显式栈自底向上转移，规避递归栈深风险。

## 常见踩坑

1. **极大值与取模溢出**：不可达状态若用 `Int64.Max` 作为无穷大，直接加上正权重会溢出变成负数；通常取 `INF: Int64 = 4000000000000000000`（$4 \times 10^{18}$）更安全。
2. **乘法取模**：`MOD = 1000000007` 或 `998244353` 时，两个接近 `MOD` 的数相乘（$10^{18}$ 量级）仍在 `Int64`（约 $9.22 \times 10^{18}$）内，但多个乘积连加后再取模可能越界，建议每步乘法后及时 `% MOD`。
3. **负数取模**：减法转移务必写成 `((a - b) % MOD + MOD) % MOD`，因为仓颉的 `%` 对负数会保留负号。

## 精选代表题

- [代码源 #554 石头剪刀布 3](https://competitive.awesomecangjie.com/dmy/solution/554.md) (普及): 线性 DP 入门范例，适合熟悉仓颉二维与滚动数组初始化写法。
- [代码源 #17 [R3E] 学习计划](https://competitive.awesomecangjie.com/dmy/solution/17.md) (提高): 经典树上分组背包，示范仓颉 `Array<ArrayList<Int64>>` 建树与二维数组合并。
- [代码源 #377 [R60E] 折叠](https://competitive.awesomecangjie.com/dmy/solution/377.md) (普及/提高-): 区间 DP 典型状态设计与枚举顺序模板。
- [代码源 #371 [R59F] 数汉堡](https://competitive.awesomecangjie.com/dmy/solution/371.md) (普及+/提高): 数位 DP 模板题，展示 `tight` 上界状态在仓颉中的清晰拆解。

## 分组题单

### 树形与换根 DP (20)

树上自底向上统计子树信息，以及两次遍历求全树答案的换根套路。

- [代码源 #35 [R6E] 树上求和](https://competitive.awesomecangjie.com/dmy/solution/35.md) (入门 · 树/换根 DP)
- [代码源 #424 [R68D] 树的高度](https://competitive.awesomecangjie.com/dmy/solution/424.md) (普及/提高- · 树/树形 DP)
- [代码源 #17 [R3E] 学习计划](https://competitive.awesomecangjie.com/dmy/solution/17.md) (提高 · 动态规划/树形 DP)
- [代码源 #179 [R29F] 好树](https://competitive.awesomecangjie.com/dmy/solution/179.md) (提高 · 树形 DP/前缀和)
- [代码源 #221 [R36F]运输线路](https://competitive.awesomecangjie.com/dmy/solution/221.md) (提高+ · 树/树形 DP/路径打包)
- [代码源 #249 [R40F] Yet another tree problem](https://competitive.awesomecangjie.com/dmy/solution/249.md) (提高 · 树形 DP/换根 DP/数论)
- [代码源 #300 [R48E]采集果子](https://competitive.awesomecangjie.com/dmy/solution/300.md) (提高 · 树/树形 DP/二分答案)
- [代码源 #327 [R52F] RECALL](https://competitive.awesomecangjie.com/dmy/solution/327.md) (提高 · 树形 DP/组合计数)
- [代码源 #372 [R59G] 拓扑排序](https://competitive.awesomecangjie.com/dmy/solution/372.md) (普及+/提高 · 树形 DP/数学)
- [代码源 #389 [R62E] 树](https://competitive.awesomecangjie.com/dmy/solution/389.md) (普及+/提高 · 树形 DP)
- [代码源 #474 [R76F] 信号分区](https://competitive.awesomecangjie.com/dmy/solution/474.md) (提高+ · 树形 DP/动态规划/贪心)
- [代码源 #539 树上区间取值](https://competitive.awesomecangjie.com/dmy/solution/539.md) (提高+ · 树形 DP)
- [代码源 #540 最佳加油路径](https://competitive.awesomecangjie.com/dmy/solution/540.md) (提高+ · 树形 DP)
- [代码源 #541 黑白树分割](https://competitive.awesomecangjie.com/dmy/solution/541.md) (提高 · 树形 DP)
- [代码源 #542 最大白色连通子树](https://competitive.awesomecangjie.com/dmy/solution/542.md) (提高+ · 换根 DP)
- [代码源 #543 昂贵的旅途](https://competitive.awesomecangjie.com/dmy/solution/543.md) (提高 · 换根 DP)
- [代码源 #544 连通染色](https://competitive.awesomecangjie.com/dmy/solution/544.md) (提高+ · 换根 DP)
- [代码源 #346 [R55F]异或的下传](https://competitive.awesomecangjie.com/dmy/solution/346.md) (省选 · 树/树形 DP/位运算)
- [代码源 #517 [R81F] 营地](https://competitive.awesomecangjie.com/dmy/solution/517.md) (提高+/省选- · 树形 DP/计数)
- [代码源 #627 树上的约数](https://competitive.awesomecangjie.com/dmy/solution/627.md) (省选/NOI- · 树形 DP/数论/质因数分解)

### 背包问题 (9)

01 背包、完全背包及倒序/正序滚动压缩状态空间。

- [代码源 #500 跳跃选择](https://competitive.awesomecangjie.com/dmy/solution/500.md) (入门 · 线性 DP/背包 DP)
- [代码源 #502 彩带切割](https://competitive.awesomecangjie.com/dmy/solution/502.md) (入门 · 线性 DP/完全背包)
- [代码源 #394 [R63D] 区间缩小](https://competitive.awesomecangjie.com/dmy/solution/394.md) (普及/提高- · 动态规划/背包)
- [代码源 #430 [R69D] 卡牌游戏](https://competitive.awesomecangjie.com/dmy/solution/430.md) (普及/提高- · 动态规划/背包)
- [代码源 #506 卡片翻面](https://competitive.awesomecangjie.com/dmy/solution/506.md) (普及- · 线性 DP/背包 DP)
- [代码源 #557 朱鹮对怪兽](https://competitive.awesomecangjie.com/dmy/solution/557.md) (普及+ · 完全背包)
- [代码源 #54 [R9F] 硬币问题](https://competitive.awesomecangjie.com/dmy/solution/54.md) (提高 · 背包/计数/分块)
- [代码源 #233 [R38E] 乘积背包](https://competitive.awesomecangjie.com/dmy/solution/233.md) (提高 · 动态规划/背包)
- [代码源 #558 自助餐](https://competitive.awesomecangjie.com/dmy/solution/558.md) (提高 · 背包 DP)

### 区间 DP (7)

按区间长度从小到大枚举断点，合并左右子区间状态。

- [代码源 #377 [R60E] 折叠](https://competitive.awesomecangjie.com/dmy/solution/377.md) (普及/提高- · 区间 DP)
- [代码源 #58 [R10D] 合成球](https://competitive.awesomecangjie.com/dmy/solution/58.md) (提高 · 区间 DP/组合数)
- [代码源 #528 [R82F] 擂台](https://competitive.awesomecangjie.com/dmy/solution/528.md) (提高+ · 区间 DP/计数)
- [代码源 #536 体育节](https://competitive.awesomecangjie.com/dmy/solution/536.md) (提高 · 区间 DP)
- [代码源 #537 洪水染色](https://competitive.awesomecangjie.com/dmy/solution/537.md) (提高+ · 区间 DP)
- [代码源 #538 祖玛](https://competitive.awesomecangjie.com/dmy/solution/538.md) (提高+ · 区间 DP)
- [代码源 #565 活跃的幼儿](https://competitive.awesomecangjie.com/dmy/solution/565.md) (提高 · 区间 DP)

### 数位与状压 DP (9)

按位限制上界或使用二进制位掩码压缩小规模集合状态。

- [代码源 #65 [R11E] 波浪数](https://competitive.awesomecangjie.com/dmy/solution/65.md) (提高 · 数位 DP)
- [代码源 #145 [R24D]发光的数码管](https://competitive.awesomecangjie.com/dmy/solution/145.md) (提高 · 数位 DP/数学)
- [代码源 #197 [R32F]染色游戏2](https://competitive.awesomecangjie.com/dmy/solution/197.md) (提高 · 状压 DP/矩阵快速幂/组合计数)
- [代码源 #371 [R59F] 数汉堡](https://competitive.awesomecangjie.com/dmy/solution/371.md) (普及+/提高 · 数位 DP)
- [代码源 #419 [R67E] 活动1](https://competitive.awesomecangjie.com/dmy/solution/419.md) (提高 · 状压 DP/子集枚举)
- [代码源 #545 特殊二进制数](https://competitive.awesomecangjie.com/dmy/solution/545.md) (提高 · 数位 DP)
- [代码源 #546 数位和整除](https://competitive.awesomecangjie.com/dmy/solution/546.md) (提高 · 数位 DP)
- [代码源 #547 数位乘积](https://competitive.awesomecangjie.com/dmy/solution/547.md) (提高+ · 数位 DP)
- [代码源 #121 [R20G]统计好数](https://competitive.awesomecangjie.com/dmy/solution/121.md) (提高+/省选- · 数位 DP/动态规划)

### 线性 DP 与递推 (31)

前缀状态转移、环形展开、单调队列与差分优化等线性模型。

- [代码源 #494 青蛙跳石头](https://competitive.awesomecangjie.com/dmy/solution/494.md) (入门 · 线性 DP)
- [代码源 #495 青蛙跳石头 2](https://competitive.awesomecangjie.com/dmy/solution/495.md) (入门 · 线性 DP)
- [代码源 #496 假期计划](https://competitive.awesomecangjie.com/dmy/solution/496.md) (入门 · 线性 DP)
- [代码源 #497 选择元素](https://competitive.awesomecangjie.com/dmy/solution/497.md) (入门 · 线性 DP)
- [代码源 #504 长跳跃](https://competitive.awesomecangjie.com/dmy/solution/504.md) (入门 · 线性 DP)
- [代码源 #505 回家的路](https://competitive.awesomecangjie.com/dmy/solution/505.md) (入门 · 线性 DP/单调队列)
- [代码源 #507 踏步机器人](https://competitive.awesomecangjie.com/dmy/solution/507.md) (入门 · 线性 DP)
- [代码源 #508 模型选择](https://competitive.awesomecangjie.com/dmy/solution/508.md) (入门 · 线性 DP/枚举)
- [代码源 #498 篮球训练](https://competitive.awesomecangjie.com/dmy/solution/498.md) (普及- · 线性 DP)
- [代码源 #499 石头剪刀布](https://competitive.awesomecangjie.com/dmy/solution/499.md) (普及- · 线性 DP)
- [代码源 #501 带权选数](https://competitive.awesomecangjie.com/dmy/solution/501.md) (普及- · 线性 DP)
- [代码源 #503 数字消除游戏](https://competitive.awesomecangjie.com/dmy/solution/503.md) (普及- · 线性 DP)
- [代码源 #554 石头剪刀布 3](https://competitive.awesomecangjie.com/dmy/solution/554.md) (普及 · 线性 DP)
- [代码源 #556 字符串袋子](https://competitive.awesomecangjie.com/dmy/solution/556.md) (普及+ · 线性 DP)
- [代码源 #560 挑战塔](https://competitive.awesomecangjie.com/dmy/solution/560.md) (普及+ · 线性 DP)
- [代码源 #102 [R17F]wow2](https://competitive.awesomecangjie.com/dmy/solution/102.md) (提高 · 递推/矩阵快速幂)
- [代码源 #220 [R36E]出题组2](https://competitive.awesomecangjie.com/dmy/solution/220.md) (提高 · 组合数学/指数生成函数/递推)
- [代码源 #548 序列粘贴](https://competitive.awesomecangjie.com/dmy/solution/548.md) (提高 · 线性 DP)
- [代码源 #550 属性检查](https://competitive.awesomecangjie.com/dmy/solution/550.md) (提高+ · 差分优化 DP)
- [代码源 #551 香料配菜](https://competitive.awesomecangjie.com/dmy/solution/551.md) (提高 · 单调队列优化 DP)
- [代码源 #552 小猫照片](https://competitive.awesomecangjie.com/dmy/solution/552.md) (提高 · 单调队列优化 DP)
- [代码源 #553 序列分段](https://competitive.awesomecangjie.com/dmy/solution/553.md) (提高 · 单调队列优化 DP)
- [代码源 #555 抛硬币奖励](https://competitive.awesomecangjie.com/dmy/solution/555.md) (提高 · 线性 DP)
- [代码源 #559 工作还是休息](https://competitive.awesomecangjie.com/dmy/solution/559.md) (提高 · 环形 DP)
- [代码源 #561 数组行走](https://competitive.awesomecangjie.com/dmy/solution/561.md) (提高 · 线性 DP)
- [代码源 #562 连锁反应](https://competitive.awesomecangjie.com/dmy/solution/562.md) (提高 · 线性 DP)
- [代码源 #563 简单字符串](https://competitive.awesomecangjie.com/dmy/solution/563.md) (提高 · 线性 DP)
- [代码源 #564 座椅搬迁](https://competitive.awesomecangjie.com/dmy/solution/564.md) (提高 · 线性 DP)
- [代码源 #566 山丘建房](https://competitive.awesomecangjie.com/dmy/solution/566.md) (提高 · 线性 DP)
- [代码源 #567 心愿清单](https://competitive.awesomecangjie.com/dmy/solution/567.md) (提高 · 线性 DP)
- [代码源 #568 鼠标输入密码](https://competitive.awesomecangjie.com/dmy/solution/568.md) (提高 · 线性 DP)

### 综合动态规划 (43)

- [代码源 #6 [R1F] 重复度不超过 k 的数](https://competitive.awesomecangjie.com/dmy/solution/6.md) (普及/提高- · 动态规划/组合数学)
- [代码源 #83 [R14E]密码](https://competitive.awesomecangjie.com/dmy/solution/83.md) (普及/提高- · 动态规划/滚动数组)
- [代码源 #241 [R39E]子序列计数](https://competitive.awesomecangjie.com/dmy/solution/241.md) (普及+ · 动态规划/前缀和)
- [代码源 #357 [R57D] WhoseName](https://competitive.awesomecangjie.com/dmy/solution/357.md) (普及/提高- · 动态规划)
- [代码源 #382 [R61D] 01串分割](https://competitive.awesomecangjie.com/dmy/solution/382.md) (普及/提高- · 动态规划)
- [代码源 #412 [R66D] 刷题计划](https://competitive.awesomecangjie.com/dmy/solution/412.md) (普及/提高- · 动态规划)
- [代码源 #413 [R66E] 安检](https://competitive.awesomecangjie.com/dmy/solution/413.md) (普及/提高- · 动态规划/组合数学)
- [代码源 #443 [R71E] 果肆连赠](https://competitive.awesomecangjie.com/dmy/solution/443.md) (普及/提高- · 动态规划)
- [代码源 #533 [R83D] 检查](https://competitive.awesomecangjie.com/dmy/solution/533.md) (普及+ · 动态规划/计数)
- [代码源 #600 缺位的二进制编号](https://competitive.awesomecangjie.com/dmy/solution/600.md) (普及- · 贪心/动态规划)
- [代码源 #48 [R8F] 括号子序列](https://competitive.awesomecangjie.com/dmy/solution/48.md) (提高 · 动态规划/计数/括号匹配)
- [代码源 #71 [R12E] 投票分组](https://competitive.awesomecangjie.com/dmy/solution/71.md) (提高 · 动态规划/组合数)
- [代码源 #78 [R13F] 答题比赛](https://competitive.awesomecangjie.com/dmy/solution/78.md) (提高 · 动态规划/单调队列/前缀最值)
- [代码源 #90 [R15F] 树上炸弹](https://competitive.awesomecangjie.com/dmy/solution/90.md) (普及+/提高 · 树/动态规划/树上差分)
- [代码源 #95 [R16E] 数组问题](https://competitive.awesomecangjie.com/dmy/solution/95.md) (普及+/提高 · 动态规划/分拆数/预处理)
- [代码源 #100 [R17D]数字跳跃](https://competitive.awesomecangjie.com/dmy/solution/100.md) (提高 · 动态规划)
- [代码源 #107 [R18E]重新粉刷](https://competitive.awesomecangjie.com/dmy/solution/107.md) (提高 · 动态规划)
- [代码源 #112 [R19D]构造序列](https://competitive.awesomecangjie.com/dmy/solution/112.md) (提高 · 动态规划/贪心)
- [代码源 #140 [R23E]第k小子序列](https://competitive.awesomecangjie.com/dmy/solution/140.md) (提高 · 字符串/动态规划/贪心)
- [代码源 #146 [R24E]成环概率](https://competitive.awesomecangjie.com/dmy/solution/146.md) (提高 · 动态规划/概率/组合数学)
- [代码源 #151 [R25D]假期活动](https://competitive.awesomecangjie.com/dmy/solution/151.md) (提高 · 动态规划)
- [代码源 #159 [R26F]勇者斗恶龙](https://competitive.awesomecangjie.com/dmy/solution/159.md) (提高 · 动态规划)
- [代码源 #167 [R27G] 山峰](https://competitive.awesomecangjie.com/dmy/solution/167.md) (提高 · 动态规划/计数/前缀和)
- [代码源 #183 [R30D]路径第K小](https://competitive.awesomecangjie.com/dmy/solution/183.md) (提高 · 二分/动态规划)
- [代码源 #208 [R34E] 整数数组](https://competitive.awesomecangjie.com/dmy/solution/208.md) (普及+/提高 · 组合数学/动态规划)
- [代码源 #213 [R35D]合并数组](https://competitive.awesomecangjie.com/dmy/solution/213.md) (提高 · 动态规划)
- [代码源 #214 [R35E]锦标赛](https://competitive.awesomecangjie.com/dmy/solution/214.md) (普及+/提高 · 概率/动态规划/数学)
- [代码源 #226 [R37E] 走亲访友](https://competitive.awesomecangjie.com/dmy/solution/226.md) (提高 · 最短路/动态规划/位运算)
- [代码源 #248 [R40E] Yet another counting problem](https://competitive.awesomecangjie.com/dmy/solution/248.md) (提高 · 动态规划/组合计数)
- [代码源 #260 [R42E]职位调整](https://competitive.awesomecangjie.com/dmy/solution/260.md) (普及+/提高 · 动态规划/树)
- [代码源 #268 [R43F]听取蛙声一片2](https://competitive.awesomecangjie.com/dmy/solution/268.md) (提高+ · 动态规划/组合数学/计数)
- [代码源 #288 [R46G]贪吃鬼](https://competitive.awesomecangjie.com/dmy/solution/288.md) (提高+ · 动态规划/计数/组合数学)
- [代码源 #408 [R65F] lcp计数](https://competitive.awesomecangjie.com/dmy/solution/408.md) (提高 · 动态规划/前缀和)
- [代码源 #450 [R72F] 划分](https://competitive.awesomecangjie.com/dmy/solution/450.md) (提高 · 动态规划/组合计数)
- [代码源 #468 [R75F] 旋律编排](https://competitive.awesomecangjie.com/dmy/solution/468.md) (提高+ · 动态规划/计数)
- [代码源 #473 [R76E] 灯带](https://competitive.awesomecangjie.com/dmy/solution/473.md) (提高 · 动态规划/计数/组合数学)
- [代码源 #485 [R78E] 递增](https://competitive.awesomecangjie.com/dmy/solution/485.md) (提高 · 动态规划)
- [代码源 #549 排列与不等号](https://competitive.awesomecangjie.com/dmy/solution/549.md) (提高 · 前缀和优化/动态规划)
- [代码源 #580 [R85F]峰](https://competitive.awesomecangjie.com/dmy/solution/580.md) (提高 · 动态规划/树状数组/计数)
- [代码源 #621 [R86D]抽牌](https://competitive.awesomecangjie.com/dmy/solution/621.md) (提高 · 动态规划/概率/前缀和)
- [代码源 #347 [R55G]数数场](https://competitive.awesomecangjie.com/dmy/solution/347.md) (省选 · 动态规划/矩阵/线段树)
- [代码源 #637 小票](https://competitive.awesomecangjie.com/dmy/solution/637.md) (提高+/省选- · 动态规划/状态压缩/计数)
- [代码源 #644 网格拍照](https://competitive.awesomecangjie.com/dmy/solution/644.md) (提高+/省选- · 动态规划/前缀和)
