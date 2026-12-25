# 仓颉二分、双指针与单调结构专题

- 专题简介: 整理整数/实数二分边界、二分答案、双指针滑动窗口、单调栈/队列及折半枚举，补全仓颉无内置 lower_bound 时的清晰手写模式。
- 覆盖题数: 64 题
- 难度分布: 入门 14 / 普及 17 / 提高 31 / 省选 / NOI 2
- 涵盖标签: 二分, 二分答案, 双指针, 滑动窗口, 折半枚举, 单调栈, 单调队列
- 网页版链接: https://competitive.awesomecangjie.com/topics/binary-search/

利用单调性把 $O(n^2)$ 降至 $O(n \log n)$ 或 $O(n)$ 是竞赛最核心的提速手段。由于仓颉标准库不像 C++ `<algorithm>` 那样自带 `lower_bound` / `upper_bound`，手写一版干净无 BUG 的二分辅助函数尤为重要。

## 仓颉常用写法

- **统一手写 `lowerBound`**：给定升序 `Array<Int64>`，维护半开或闭区间：
  - `var l: Int64 = 0`，`var r: Int64 = n`（表示首个满足 `a[pos] >= target` 的下标，`n` 表示不存在）；
  - 循环条件 `while (l < r)`，取中点 `let mid = l + (r - l) / 2`，若 `a[mid] >= target` 则 `r = mid`，否则 `l = mid + 1`。
- **单调栈与单调队列**：无需引入复杂双端队列，直接用定长 `Array<Int64>` 配 `top` 或 `head` / `tail` 整型游标模拟栈和双端队列，零装箱、极速且完全可控。
- **排序配合**：导入 `std.sort.*` 调用 `sort(arr)` 对 `Array<Int64>` 原地升序排序，再接双指针或二分即可。

## 常见踩坑

1. **二分中点与死循环**：当区间包含负数边界时，切勿用 `(l + r) / 2`（向零取整会出错）或直接相加溢出，用 `l + (r - l) / 2`（或 `l + ((r - l) >> 1)`）在任何正负区间下都正确。
2. **双指针右端点越界**：在 `while (r < n && check())` 中务必把 `r < n` 放在 `&&` 左侧短路保护；左端点收缩后注意先更新贡献再 `l += 1`。
3. **二分答案的上界估计**：若答案可能达 $10^{18}$，验证函数内部累加或相乘前需防溢出，必要时遇到超界直接提前 `return false`。

## 精选代表题

- [代码源 #56 [R10B] 平方数](https://competitive.awesomecangjie.com/dmy/solution/56.md) (入门): 入门二分边界模板题，演示整数二分防死循环与防溢出的标准写法。
- [代码源 #30 [R5F] 知识点复习](https://competitive.awesomecangjie.com/dmy/solution/30.md) (入门): 排序 + 折半枚举 + 二分查表，展示 `std.sort.*` 与手写 `lowerBound` 的配合。
- [代码源 #5 [R1E] 过分的子区间](https://competitive.awesomecangjie.com/dmy/solution/5.md) (普及/提高-): 双指针与二分结合维护区间合法性，适合练习区间单调性维护。

## 分组题单

### 二分查找与二分答案 (44)

整数/实数二分边界模板、单调性判定与值域二分答案。

- [代码源 #30 [R5F] 知识点复习](https://competitive.awesomecangjie.com/dmy/solution/30.md) (入门 · 二分/折半枚举/排序)
- [代码源 #34 [R6D] 数字矩阵](https://competitive.awesomecangjie.com/dmy/solution/34.md) (入门 · 二分/计数)
- [代码源 #56 [R10B] 平方数](https://competitive.awesomecangjie.com/dmy/solution/56.md) (入门 · 二分/数学)
- [代码源 #585 两份新年礼物](https://competitive.awesomecangjie.com/dmy/solution/585.md) (入门 · 二分)
- [代码源 #586 计数器校准](https://competitive.awesomecangjie.com/dmy/solution/586.md) (入门 · 二分/前缀和)
- [代码源 #587 翻找编号卡](https://competitive.awesomecangjie.com/dmy/solution/587.md) (入门 · 二分)
- [代码源 #588 双人组队](https://competitive.awesomecangjie.com/dmy/solution/588.md) (入门 · 二分/双指针)
- [代码源 #589 睡了多久](https://competitive.awesomecangjie.com/dmy/solution/589.md) (入门 · 二分/前缀和)
- [代码源 #591 表情接龙](https://competitive.awesomecangjie.com/dmy/solution/591.md) (入门 · 二分)
- [代码源 #592 毒效倒计时](https://competitive.awesomecangjie.com/dmy/solution/592.md) (入门 · 二分)
- [代码源 #5 [R1E] 过分的子区间](https://competitive.awesomecangjie.com/dmy/solution/5.md) (普及/提高- · 双指针/二分)
- [代码源 #376 [R60D] 药品](https://competitive.awesomecangjie.com/dmy/solution/376.md) (普及 · 二分答案/贪心)
- [代码源 #582 雪橇出发](https://competitive.awesomecangjie.com/dmy/solution/582.md) (普及- · 二分/贪心/前缀和)
- [代码源 #583 水族箱加水](https://competitive.awesomecangjie.com/dmy/solution/583.md) (普及- · 二分/前缀和)
- [代码源 #584 没被写下的数](https://competitive.awesomecangjie.com/dmy/solution/584.md) (普及 · 二分)
- [代码源 #590 数字复制机](https://competitive.awesomecangjie.com/dmy/solution/590.md) (普及 · 二分)
- [代码源 #593 木料怎么切](https://competitive.awesomecangjie.com/dmy/solution/593.md) (普及 · 二分)
- [代码源 #594 还要比几轮](https://competitive.awesomecangjie.com/dmy/solution/594.md) (普及 · 二分)
- [代码源 #595 两张倍数表](https://competitive.awesomecangjie.com/dmy/solution/595.md) (普及 · 二分)
- [代码源 #596 数轴跳格子](https://competitive.awesomecangjie.com/dmy/solution/596.md) (普及 · 二分)
- [代码源 #606 力量训练营](https://competitive.awesomecangjie.com/dmy/solution/606.md) (普及 · 贪心/二分)
- [代码源 #609 怪兽挡路](https://competitive.awesomecangjie.com/dmy/solution/609.md) (普及+ · 贪心/二分答案)
- [代码源 #617 羊羹怎么切](https://competitive.awesomecangjie.com/dmy/solution/617.md) (普及 · 二分)
- [代码源 #12 [R2F] 带修求和](https://competitive.awesomecangjie.com/dmy/solution/12.md) (提高 · 树状数组/二分)
- [代码源 #64 [R11D] 山谷数](https://competitive.awesomecangjie.com/dmy/solution/64.md) (提高 · 枚举/二分)
- [代码源 #89 [R15E] 扫地机器人](https://competitive.awesomecangjie.com/dmy/solution/89.md) (普及+/提高 · 二分/贪心/双指针)
- [代码源 #126 [R21E]物品移动](https://competitive.awesomecangjie.com/dmy/solution/126.md) (提高 · 前缀和/二分/模拟)
- [代码源 #138 [R23C]最大指数](https://competitive.awesomecangjie.com/dmy/solution/138.md) (提高 · 数论/二分)
- [代码源 #139 [R23D]三角形数阵](https://competitive.awesomecangjie.com/dmy/solution/139.md) (提高 · 数学/二分)
- [代码源 #157 [R26D]美食节](https://competitive.awesomecangjie.com/dmy/solution/157.md) (提高 · 前缀和/二分)
- [代码源 #183 [R30D]路径第K小](https://competitive.awesomecangjie.com/dmy/solution/183.md) (提高 · 二分/动态规划)
- [代码源 #231 [R38C]幂](https://competitive.awesomecangjie.com/dmy/solution/231.md) (提高 · 数论/二分)
- [代码源 #242 [R39F]相似数组](https://competitive.awesomecangjie.com/dmy/solution/242.md) (提高 · 线段树/二分/滑动窗口)
- [代码源 #253 [R41D]和一位](https://competitive.awesomecangjie.com/dmy/solution/253.md) (提高 · 排序/双指针/二分)
- [代码源 #259 [R42D]超市](https://competitive.awesomecangjie.com/dmy/solution/259.md) (提高 · 二分/贪心)
- [代码源 #293 [R47E]集合](https://competitive.awesomecangjie.com/dmy/solution/293.md) (提高 · 二分/贪心)
- [代码源 #300 [R48E]采集果子](https://competitive.awesomecangjie.com/dmy/solution/300.md) (提高 · 树/树形 DP/二分答案)
- [代码源 #312 [R50D]三元组2](https://competitive.awesomecangjie.com/dmy/solution/312.md) (提高 · 排序/双指针/二分)
- [代码源 #338 [R54E]二元组和四元组](https://competitive.awesomecangjie.com/dmy/solution/338.md) (提高 · 数学/二分)
- [代码源 #407 [R65E] 运动的点](https://competitive.awesomecangjie.com/dmy/solution/407.md) (普及+/提高 · 排序/二分)
- [代码源 #487 [R78G] 信标](https://competitive.awesomecangjie.com/dmy/solution/487.md) (提高+ · 基环树/前后缀最小值/二分)
- [代码源 #635 对折纸带](https://competitive.awesomecangjie.com/dmy/solution/635.md) (提高 · 排序/二分/贪心)
- [代码源 #643 彩球](https://competitive.awesomecangjie.com/dmy/solution/643.md) (提高 · 二分/贪心/排序)
- [代码源 #640 领礼物](https://competitive.awesomecangjie.com/dmy/solution/640.md) (省选/NOI- · 图论/BFS/二分)

### 双指针与滑动窗口 (13)

尺取法维护合法区间与定长/变长滑动窗口最值统计。

- [代码源 #40 [R7D] 最小极差](https://competitive.awesomecangjie.com/dmy/solution/40.md) (入门 · 双指针/排序/归并)
- [代码源 #325 [R52D] RECA](https://competitive.awesomecangjie.com/dmy/solution/325.md) (入门 · 滑动窗口/字符串)
- [代码源 #429 [R69C] 这是一个01串题4](https://competitive.awesomecangjie.com/dmy/solution/429.md) (入门 · 滑动窗口)
- [代码源 #16 [R3D] 三角形](https://competitive.awesomecangjie.com/dmy/solution/16.md) (普及/提高- · 双指针/排序)
- [代码源 #388 [R62D] 好子串](https://competitive.awesomecangjie.com/dmy/solution/388.md) (普及/提高- · 双指针)
- [代码源 #571 怪物](https://competitive.awesomecangjie.com/dmy/solution/571.md) (普及- · 贪心/滑动窗口)
- [代码源 #266 [R43D]序列(Hard ver.)](https://competitive.awesomecangjie.com/dmy/solution/266.md) (提高 · 排序/双指针/计数)
- [代码源 #336 [R54C]切割圆](https://competitive.awesomecangjie.com/dmy/solution/336.md) (提高 · 滑动窗口/位运算)
- [代码源 #337 [R54D]取模加和交换](https://competitive.awesomecangjie.com/dmy/solution/337.md) (提高 · 排序/双指针/差分)
- [代码源 #461 [R74E] 三角形具有稳定性](https://competitive.awesomecangjie.com/dmy/solution/461.md) (普及+/提高 · 排序/双指针/鸽巢原理)
- [代码源 #480 [R77F] 巡检](https://competitive.awesomecangjie.com/dmy/solution/480.md) (提高+ · 分治/双指针)
- [代码源 #522 [R81D] 货物](https://competitive.awesomecangjie.com/dmy/solution/522.md) (普及+/提高 · 双指针/计数)
- [代码源 #631 队伍分配](https://competitive.awesomecangjie.com/dmy/solution/631.md) (提高 · 贪心/双指针/排序)

### 单调栈、单调队列与折半枚举 (7)

线性求左右最近更大/更小元素、队列维护窗口极值与 Meet-in-the-Middle。

- [代码源 #505 回家的路](https://competitive.awesomecangjie.com/dmy/solution/505.md) (入门 · 线性 DP/单调队列)
- [代码源 #438 [R70F] 锚点](https://competitive.awesomecangjie.com/dmy/solution/438.md) (普及/提高- · 单调栈/离线/线段树)
- [代码源 #78 [R13F] 答题比赛](https://competitive.awesomecangjie.com/dmy/solution/78.md) (提高 · 动态规划/单调队列/前缀最值)
- [代码源 #240 [R39D]购买股票](https://competitive.awesomecangjie.com/dmy/solution/240.md) (提高 · 单调栈)
- [代码源 #432 [R69F] 数组相同](https://competitive.awesomecangjie.com/dmy/solution/432.md) (普及+/提高 · 构造/折半枚举)
- [代码源 #626 拿牌](https://competitive.awesomecangjie.com/dmy/solution/626.md) (提高 · 博弈论/单调栈/稀疏表)
- [代码源 #280 [R45F]消失的沙威玛](https://competitive.awesomecangjie.com/dmy/solution/280.md) (省选 · 树/重链剖分/单调栈)
