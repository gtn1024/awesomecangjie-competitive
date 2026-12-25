# 仓颉贪心与构造专题

- 专题简介: 汇集排序配对、区间覆盖、反悔贪心、对顶堆及各类构造问题，整理仓颉自定义排序比较器、手写堆与批量输出实践要点。
- 覆盖题数: 103 题
- 难度分布: 入门 14 / 普及 41 / 提高 41 / 省选 / NOI 7
- 涵盖标签: 贪心, 构造
- 网页版链接: https://competitive.awesomecangjie.com/topics/greedy-constructive/

贪心与构造题往往代码不长，但在竞赛中对排序比较器写法、堆结构实现以及多组/大体积输出的常数把控要求较高。

## 仓颉实现要点

- **自定义排序比较器**：导入 `std.sort.*` 后，可使用 `sort(arr, by: { a, b => ... })` 对自定义结构体或元组排序；比较函数需返回 `Ordering.LT`、`Ordering.GT` 或 `Ordering.EQ`。
- **手写二叉堆 / 对顶堆**：仓颉标准库未内置 `priority_queue`，涉及反悔贪心或动态维护前 $k$ 大（对顶堆）时，直接用 `Array<Int64>` 或 `ArrayList<Int64>` 封装上浮（`siftUp`）与下沉（`siftDown`）几十行即可搞定，且无额外对象装箱开销。
- **构造题批量输出优化**：构造方案经常需要输出 $10^5$ 级别的整数或字符串，使用 `StringBuilder`（`std.collection.*`）拼接后一次性 `println(sb.toString())`，比循环调用 `println` 快数倍。

## 常见踩坑

1. **比较器切勿直接做减法**：按 `a - b` 推导大小关系在极值处可能溢出；应始终用显式条件判断 `if (a < b) { Ordering.LT } else if (a > b) { Ordering.GT } else { Ordering.EQ }`。
2. **注意构造题的严格单调/边界条件**：比如前导零限制（$n > 1$ 时首位不可为 `0`）、空集或 $n = 1$ 的极端情况，构造完成后建议顺手做一次合法性断言或无解兜底（输出 `-1` / `No`）。
3. **区间贪心的端点排序优先级**：做区间覆盖或不相交调度时，注意区分按「右端点升序」还是按「左端点升序、右端点降序」，并在排序比较器中写全第二关键字。

## 精选代表题

- [代码源 #7 [R2A] 三人组队](https://competitive.awesomecangjie.com/dmy/solution/7.md) (入门): 线性扫描维护前三大值的入门贪心，适合熟悉仓颉基础读入与分支写法。
- [代码源 #105 [R18C]支架2](https://competitive.awesomecangjie.com/dmy/solution/105.md) (提高): 排序后双指针贪心匹配标准模型，示范 `std.sort.*` 升序排序与线性配对。
- [代码源 #177 [R29D]平滑数](https://competitive.awesomecangjie.com/dmy/solution/177.md) (提高): 带未来下界约束的贪心构造，展示预处理后缀约束数组与逐位最小化构造。
- [代码源 #84 [R14F] 战队选人2](https://competitive.awesomecangjie.com/dmy/solution/84.md) (提高): 枚举 + 前缀和 + 手写对顶堆动态维护前 $R$ 大之和，$n = 10^6$ 下的高性能仓颉贪心范例。

## 分组题单

### 构造与贪心构造 (19)

根据不变量、奇偶性或上下界约束直接构造合法方案。

- [代码源 #322 [R52A] R](https://competitive.awesomecangjie.com/dmy/solution/322.md) (入门 · 数学/构造)
- [代码源 #354 [R57A] FakeAge](https://competitive.awesomecangjie.com/dmy/solution/354.md) (入门 · 构造)
- [代码源 #435 [R70C] 弱化](https://competitive.awesomecangjie.com/dmy/solution/435.md) (入门 · 构造)
- [代码源 #326 [R52E] RECAL](https://competitive.awesomecangjie.com/dmy/solution/326.md) (普及- · 交互/二进制/构造)
- [代码源 #442 [R71D] 择邻定向](https://competitive.awesomecangjie.com/dmy/solution/442.md) (普及- · 图论/连通分量/构造)
- [代码源 #455 [R73E] 跳跳棋](https://competitive.awesomecangjie.com/dmy/solution/455.md) (中等 · 数论/构造)
- [代码源 #177 [R29D]平滑数](https://competitive.awesomecangjie.com/dmy/solution/177.md) (提高 · 贪心/构造)
- [代码源 #272 [R44D]好玩的游戏](https://competitive.awesomecangjie.com/dmy/solution/272.md) (提高 · 构造/并查集)
- [代码源 #273 [R44E]路径数为K](https://competitive.awesomecangjie.com/dmy/solution/273.md) (提高 · 构造/图论/数学)
- [代码源 #292 [R47D]树与直径](https://competitive.awesomecangjie.com/dmy/solution/292.md) (提高 · 构造/贪心)
- [代码源 #299 [R48D]小球移动](https://competitive.awesomecangjie.com/dmy/solution/299.md) (提高 · 构造/模拟)
- [代码源 #364 [R58E] 排序](https://competitive.awesomecangjie.com/dmy/solution/364.md) (提高 · 构造/排序)
- [代码源 #432 [R69F] 数组相同](https://competitive.awesomecangjie.com/dmy/solution/432.md) (普及+/提高 · 构造/折半枚举)
- [代码源 #454 [R73D] 计数器](https://competitive.awesomecangjie.com/dmy/solution/454.md) (提高 · 构造/数学)
- [代码源 #510 [R80E] 陈列记录](https://competitive.awesomecangjie.com/dmy/solution/510.md) (提高+ · 构造/拓扑排序)
- [代码源 #516 [R81E] 均值](https://competitive.awesomecangjie.com/dmy/solution/516.md) (提高+ · 构造/贪心)
- [代码源 #573 灯光师](https://competitive.awesomecangjie.com/dmy/solution/573.md) (普及+/提高 · 位运算/贪心/构造)
- [代码源 #365 [R58F] 回路](https://competitive.awesomecangjie.com/dmy/solution/365.md) (提高+/省选- · 构造/图论)
- [代码源 #535 [R83F] 构造全球化](https://competitive.awesomecangjie.com/dmy/solution/535.md) (提高+/省选- · 数论/中国剩余定理/构造)

### 排序与双指针贪心 (19)

排序后配合双指针、区间覆盖或邻项交换确定最优顺序。

- [代码源 #7 [R2A] 三人组队](https://competitive.awesomecangjie.com/dmy/solution/7.md) (入门 · 贪心/排序)
- [代码源 #251 [R41B]购物](https://competitive.awesomecangjie.com/dmy/solution/251.md) (入门 · 排序/贪心)
- [代码源 #392 [R63B] 升级包](https://competitive.awesomecangjie.com/dmy/solution/392.md) (入门 · 贪心/排序)
- [代码源 #599 最后一个箱子](https://competitive.awesomecangjie.com/dmy/solution/599.md) (入门 · 贪心/排序)
- [代码源 #76 [R13D] 支架](https://competitive.awesomecangjie.com/dmy/solution/76.md) (普及- · 贪心/排序)
- [代码源 #331 [R53D] 数组积](https://competitive.awesomecangjie.com/dmy/solution/331.md) (普及- · 贪心/前缀和/排序)
- [代码源 #342 [R55B]买礼物](https://competitive.awesomecangjie.com/dmy/solution/342.md) (普及 · 贪心/排序)
- [代码源 #368 [R59C] 淘汰赛](https://competitive.awesomecangjie.com/dmy/solution/368.md) (普及- · 模拟/排序/贪心)
- [代码源 #406 [R65D] 构造树](https://competitive.awesomecangjie.com/dmy/solution/406.md) (普及/提高- · 贪心/排序)
- [代码源 #525 [R82C] 取饼干](https://competitive.awesomecangjie.com/dmy/solution/525.md) (普及 · 贪心/排序)
- [代码源 #604 棋子巡线](https://competitive.awesomecangjie.com/dmy/solution/604.md) (普及 · 贪心/排序)
- [代码源 #605 争取选票](https://competitive.awesomecangjie.com/dmy/solution/605.md) (普及 · 贪心/排序)
- [代码源 #89 [R15E] 扫地机器人](https://competitive.awesomecangjie.com/dmy/solution/89.md) (普及+/提高 · 二分/贪心/双指针)
- [代码源 #105 [R18C]支架2](https://competitive.awesomecangjie.com/dmy/solution/105.md) (提高 · 贪心/排序)
- [代码源 #117 [R20C]两两不同](https://competitive.awesomecangjie.com/dmy/solution/117.md) (提高 · 贪心/排序)
- [代码源 #311 [R50C]截断加法](https://competitive.awesomecangjie.com/dmy/solution/311.md) (提高 · 贪心/排序)
- [代码源 #631 队伍分配](https://competitive.awesomecangjie.com/dmy/solution/631.md) (提高 · 贪心/双指针/排序)
- [代码源 #635 对折纸带](https://competitive.awesomecangjie.com/dmy/solution/635.md) (提高 · 排序/二分/贪心)
- [代码源 #643 彩球](https://competitive.awesomecangjie.com/dmy/solution/643.md) (提高 · 二分/贪心/排序)

### 进阶贪心（堆 / 数据结构 / 树） (16)

结合对顶堆、线段树、树状数组或树上倍增的反悔与动态贪心。

- [代码源 #582 雪橇出发](https://competitive.awesomecangjie.com/dmy/solution/582.md) (普及- · 二分/贪心/前缀和)
- [代码源 #600 缺位的二进制编号](https://competitive.awesomecangjie.com/dmy/solution/600.md) (普及- · 贪心/动态规划)
- [代码源 #606 力量训练营](https://competitive.awesomecangjie.com/dmy/solution/606.md) (普及 · 贪心/二分)
- [代码源 #84 [R14F] 战队选人2](https://competitive.awesomecangjie.com/dmy/solution/84.md) (提高 · 贪心/对顶堆)
- [代码源 #101 [R17E]线路架设](https://competitive.awesomecangjie.com/dmy/solution/101.md) (提高 · 贪心/树上倍增)
- [代码源 #112 [R19D]构造序列](https://competitive.awesomecangjie.com/dmy/solution/112.md) (提高 · 动态规划/贪心)
- [代码源 #140 [R23E]第k小子序列](https://competitive.awesomecangjie.com/dmy/solution/140.md) (提高 · 字符串/动态规划/贪心)
- [代码源 #184 [R30E] 彩色小球](https://competitive.awesomecangjie.com/dmy/solution/184.md) (普及+/提高 · 拓扑排序/贪心)
- [代码源 #215 [R35F]最小逆序对](https://competitive.awesomecangjie.com/dmy/solution/215.md) (提高 · 逆序对/树状数组/线段树)
- [代码源 #259 [R42D]超市](https://competitive.awesomecangjie.com/dmy/solution/259.md) (提高 · 二分/贪心)
- [代码源 #293 [R47E]集合](https://competitive.awesomecangjie.com/dmy/solution/293.md) (提高 · 二分/贪心)
- [代码源 #359 [R57F] YourName](https://competitive.awesomecangjie.com/dmy/solution/359.md) (提高 · 线段树/贪心)
- [代码源 #396 [R63F] 这是一个01串题3](https://competitive.awesomecangjie.com/dmy/solution/396.md) (普及+/提高 · 贪心/离线查询/树状数组)
- [代码源 #474 [R76F] 信号分区](https://competitive.awesomecangjie.com/dmy/solution/474.md) (提高+ · 树形 DP/动态规划/贪心)
- [代码源 #114 [R19F]操作序列](https://competitive.awesomecangjie.com/dmy/solution/114.md) (提高+/省选- · 线段树/离线/贪心)
- [代码源 #534 [R83E] 顺序](https://competitive.awesomecangjie.com/dmy/solution/534.md) (提高+/省选- · 图论/拓扑排序/贪心)

### 基础与综合贪心 (49)

- [代码源 #8 [R2B] 向前看](https://competitive.awesomecangjie.com/dmy/solution/8.md) (入门 · 贪心/模拟)
- [代码源 #74 [R13B] n位数](https://competitive.awesomecangjie.com/dmy/solution/74.md) (入门 · 贪心)
- [代码源 #175 [R29B]最少修改](https://competitive.awesomecangjie.com/dmy/solution/175.md) (入门 · 模拟/贪心)
- [代码源 #423 [R68C] 这是一道01串题3](https://competitive.awesomecangjie.com/dmy/solution/423.md) (入门 · 贪心)
- [代码源 #453 [R73C] 贴纸机](https://competitive.awesomecangjie.com/dmy/solution/453.md) (简单 · 贪心)
- [代码源 #490 [R79C] 卡片](https://competitive.awesomecangjie.com/dmy/solution/490.md) (入门 · 贪心)
- [代码源 #492 [R79E] 这是一道01串题5](https://competitive.awesomecangjie.com/dmy/solution/492.md) (入门 · 贪心/思维)
- [代码源 #94 [R16D] 通关](https://competitive.awesomecangjie.com/dmy/solution/94.md) (普及/提高- · 贪心/倒推)
- [代码源 #116 [R20B]最佳搭档](https://competitive.awesomecangjie.com/dmy/solution/116.md) (普及+ · 数学/贪心)
- [代码源 #187 [R31B]删除数字](https://competitive.awesomecangjie.com/dmy/solution/187.md) (普及 · 贪心/数学)
- [代码源 #193 [R32B]优美数组](https://competitive.awesomecangjie.com/dmy/solution/193.md) (普及 · 贪心)
- [代码源 #199 [R33B]中位数](https://competitive.awesomecangjie.com/dmy/solution/199.md) (普及 · 贪心)
- [代码源 #205 [R34B]括号回文串](https://competitive.awesomecangjie.com/dmy/solution/205.md) (普及 · 贪心)
- [代码源 #270 [R44B]任务处理](https://competitive.awesomecangjie.com/dmy/solution/270.md) (普及 · 模拟/贪心)
- [代码源 #376 [R60D] 药品](https://competitive.awesomecangjie.com/dmy/solution/376.md) (普及 · 二分答案/贪心)
- [代码源 #393 [R63C] 这是一个01串题1](https://competitive.awesomecangjie.com/dmy/solution/393.md) (普及 · 贪心/差分数组)
- [代码源 #431 [R69E] 协调串](https://competitive.awesomecangjie.com/dmy/solution/431.md) (普及/提高- · 枚举/贪心)
- [代码源 #571 怪物](https://competitive.awesomecangjie.com/dmy/solution/571.md) (普及- · 贪心/滑动窗口)
- [代码源 #577 [R85C]商店](https://competitive.awesomecangjie.com/dmy/solution/577.md) (普及 · 贪心/并查集)
- [代码源 #597 蜗蜗修台阶](https://competitive.awesomecangjie.com/dmy/solution/597.md) (普及 · 贪心)
- [代码源 #598 正负接力](https://competitive.awesomecangjie.com/dmy/solution/598.md) (普及- · 贪心)
- [代码源 #601 祭坛上的双色石](https://competitive.awesomecangjie.com/dmy/solution/601.md) (普及- · 贪心/枚举)
- [代码源 #602 一枚印章](https://competitive.awesomecangjie.com/dmy/solution/602.md) (普及 · 贪心)
- [代码源 #603 长高的花圃](https://competitive.awesomecangjie.com/dmy/solution/603.md) (普及 · 贪心/差分)
- [代码源 #607 赶工清单](https://competitive.awesomecangjie.com/dmy/solution/607.md) (普及 · 贪心)
- [代码源 #608 从一个 1 开始](https://competitive.awesomecangjie.com/dmy/solution/608.md) (普及 · 贪心)
- [代码源 #609 怪兽挡路](https://competitive.awesomecangjie.com/dmy/solution/609.md) (普及+ · 贪心/二分答案)
- [代码源 #610 相邻的糖果盒](https://competitive.awesomecangjie.com/dmy/solution/610.md) (普及- · 贪心)
- [代码源 #611 最后一次写入](https://competitive.awesomecangjie.com/dmy/solution/611.md) (普及- · 贪心)
- [代码源 #612 圆桌座次](https://competitive.awesomecangjie.com/dmy/solution/612.md) (普及- · 贪心)
- [代码源 #613 史莱姆工坊](https://competitive.awesomecangjie.com/dmy/solution/613.md) (普及- · 贪心)
- [代码源 #614 群岛断桥](https://competitive.awesomecangjie.com/dmy/solution/614.md) (普及- · 贪心)
- [代码源 #615 诗与地狱犬](https://competitive.awesomecangjie.com/dmy/solution/615.md) (普及- · 贪心)
- [代码源 #616 成对变号](https://competitive.awesomecangjie.com/dmy/solution/616.md) (普及- · 贪心)
- [代码源 #131 [R22C]奇偶偶奇](https://competitive.awesomecangjie.com/dmy/solution/131.md) (提高 · 贪心)
- [代码源 #176 [R29C]机器人移动](https://competitive.awesomecangjie.com/dmy/solution/176.md) (提高 · 贪心/数学)
- [代码源 #201 [R33D]树加减](https://competitive.awesomecangjie.com/dmy/solution/201.md) (提高 · 树/贪心/DFS)
- [代码源 #218 [R36C]画廊](https://competitive.awesomecangjie.com/dmy/solution/218.md) (提高 · 贪心)
- [代码源 #283 [R46C]文字编辑器](https://competitive.awesomecangjie.com/dmy/solution/283.md) (提高 · 贪心/模拟)
- [代码源 #287 [R46F]环操作](https://competitive.awesomecangjie.com/dmy/solution/287.md) (提高 · 贪心/中位数/差分)
- [代码源 #395 [R63E] 这是一个01串题2](https://competitive.awesomecangjie.com/dmy/solution/395.md) (普及+/提高 · 贪心/前缀和)
- [代码源 #425 [R68E] 尖塔](https://competitive.awesomecangjie.com/dmy/solution/425.md) (普及+/提高 · 贪心/数据结构)
- [代码源 #444 [R71F] 高塔传讯](https://competitive.awesomecangjie.com/dmy/solution/444.md) (普及+/提高 · 树/笛卡尔树/贪心)
- [代码源 #467 [R75E] 网络重启](https://competitive.awesomecangjie.com/dmy/solution/467.md) (提高+ · 图论/Kruskal 重构树/并查集)
- [代码源 #472 [R76D] 检修顺序](https://competitive.awesomecangjie.com/dmy/solution/472.md) (提高 · 贪心/前缀和)
- [代码源 #634 数组操作](https://competitive.awesomecangjie.com/dmy/solution/634.md) (提高 · 贪心/数学)
- [代码源 #243 [R39G]数字](https://competitive.awesomecangjie.com/dmy/solution/243.md) (省选 · 贪心/数据结构/平衡树)
- [代码源 #280 [R45F]消失的沙威玛](https://competitive.awesomecangjie.com/dmy/solution/280.md) (省选 · 树/重链剖分/单调栈)
- [代码源 #638 联动灯组](https://competitive.awesomecangjie.com/dmy/solution/638.md) (省选/NOI- · 位运算/贪心/差分)
