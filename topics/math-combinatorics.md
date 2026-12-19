# 仓颉数论与组合计数专题

- 专题简介: 涵盖素数筛、欧拉函数、快速幂与逆元、组合数预处理、容斥原理与概率期望，总结仓颉 64 位整数取模与内存紧凑优化。
- 覆盖题数: 112 题
- 难度分布: 入门 10 / 普及 15 / 提高 72 / 省选 / NOI 15
- 涵盖标签: 数论, 组合数学, 组合计数, 组合数, 计数, 容斥原理, 生成函数, 模运算, 快速幂, 矩阵快速幂, 逆元, 欧拉函数, 质因数分解, 筛法, 莫比乌斯反演, 概率, 欧拉五边形数定理
- 网页版链接: https://competitive.awesomecangjie.com/topics/math-combinatorics/

数论与组合计数在算法竞赛中代码量通常不大，但**边界、取模与内存紧凑性**决定了程序是否会在大数据下 WA 或 MLE。

## 仓颉数学计算要点

- **快速幂模板简洁稳定**：使用 `Int64` 配合位判断 `(e & 1) == 1` 与 `e >>= 1`，注意底数先取模 `var a = base % mod`，否则第一次自乘就可能溢出 `Int64`。
- **组合数预处理**：预先分配 `fac` 和 `invFac` 两个 `Array<Int64>`，用快速幂求 `fac[N]` 的逆元后倒推 `invFac[i] = invFac[i + 1] * (i + 1) % MOD`，即可 $O(1)$ 回答任意 $C(n, m)$ 查询。
- **紧凑数组节省内存**：像欧拉筛、最小质因子表或 $\varphi(n)$ 表在 $n \ge 5 \times 10^6$ 时，若每个元素不超过 $2^{32}-1$（如小于 `998244353` 的模数前缀和），可用 `Array<UInt32>` 存表、计算时转回 `Int64`，直接省下一半内存。

## 常见踩坑

1. **`x * y % MOD` 先对因子取模**：当 `x` 本身来自输入（比如可达 $10^{12}$），即使另一个乘数 $< 10^9$，直接相乘也会溢出 `Int64`，必须写成 `(x % MOD) * (y % MOD) % MOD`。
2. **欧拉筛内层循环退出条件**：写线性筛时切记 `if (i % p == 0) { break }`，避免合数被重复筛到导致复杂度退化或函数值算重。
3. **逆元存在前提**：仅当模数 $p$ 为素数且 $a \not\equiv 0 \pmod p$ 时才能用 $a^{p-2} \bmod p$ 求逆元；一般情况请用扩展欧几里得 `exgcd`。

## 精选代表题

- [代码源 #66 [R11F] 二维gcd和2](https://competitive.awesomecangjie.com/dmy/solution/66.md) (提高): 埃氏筛求欧拉函数 + 前缀和，演示 `Array<UInt32>` 压半内存与防乘法溢出技巧。
- [代码源 #99 [R17C]投票分组2](https://competitive.awesomecangjie.com/dmy/solution/99.md) (提高): 数论与前缀和结合的中高难度计数分析题。
- [代码源 #119 [R20E]数对谜题](https://competitive.awesomecangjie.com/dmy/solution/119.md) (提高): 经典数论整除与数对性质推导。

## 分组题单

### 数论基础、筛法与欧拉函数 (32)

素数筛、质因数分解、gcd/exgcd 与欧拉函数等数论核心工具。

- [代码源 #15 [R3C] 公因数之和](https://competitive.awesomecangjie.com/dmy/solution/15.md) (入门 · 数论/数学)
- [代码源 #21 [R4C] 因式分解](https://competitive.awesomecangjie.com/dmy/solution/21.md) (入门 · 数论)
- [代码源 #26 [R5B] 次大质因数](https://competitive.awesomecangjie.com/dmy/solution/26.md) (入门 · 数论)
- [代码源 #263 [R43A]猜数](https://competitive.awesomecangjie.com/dmy/solution/263.md) (入门 · 枚举/数论)
- [代码源 #10 [R2D] 倍数问题](https://competitive.awesomecangjie.com/dmy/solution/10.md) (普及/提高- · 数论/数学)
- [代码源 #39 [R7C] 二维gcd和](https://competitive.awesomecangjie.com/dmy/solution/39.md) (普及- · 数论/欧拉函数)
- [代码源 #70 [R12D] 二维gcd和3](https://competitive.awesomecangjie.com/dmy/solution/70.md) (普及- · 数论/欧拉函数)
- [代码源 #229 [R38A]不为倍数](https://competitive.awesomecangjie.com/dmy/solution/229.md) (普及 · 模拟/数论)
- [代码源 #282 [R46B]质数和](https://competitive.awesomecangjie.com/dmy/solution/282.md) (普及 · 数论/筛法)
- [代码源 #455 [R73E] 跳跳棋](https://competitive.awesomecangjie.com/dmy/solution/455.md) (中等 · 数论/构造)
- [代码源 #66 [R11F] 二维gcd和2](https://competitive.awesomecangjie.com/dmy/solution/66.md) (提高 · 数学/欧拉函数/数论)
- [代码源 #99 [R17C]投票分组2](https://competitive.awesomecangjie.com/dmy/solution/99.md) (提高 · 前缀和/数论)
- [代码源 #110 [R19B]乘法](https://competitive.awesomecangjie.com/dmy/solution/110.md) (提高 · 模拟/数论/高精度)
- [代码源 #119 [R20E]数对谜题](https://competitive.awesomecangjie.com/dmy/solution/119.md) (提高 · 数论)
- [代码源 #138 [R23C]最大指数](https://competitive.awesomecangjie.com/dmy/solution/138.md) (提高 · 数论/二分)
- [代码源 #166 [R27F]公约数](https://competitive.awesomecangjie.com/dmy/solution/166.md) (提高 · 数论/莫比乌斯反演)
- [代码源 #228 [R37G]烹饪大赛](https://competitive.awesomecangjie.com/dmy/solution/228.md) (提高 · 数论/欧拉函数/莫比乌斯反演)
- [代码源 #231 [R38C]幂](https://competitive.awesomecangjie.com/dmy/solution/231.md) (提高 · 数论/二分)
- [代码源 #249 [R40F] Yet another tree problem](https://competitive.awesomecangjie.com/dmy/solution/249.md) (提高 · 树形 DP/换根 DP/数论)
- [代码源 #318 [R51D] 听取蛙声一片3](https://competitive.awesomecangjie.com/dmy/solution/318.md) (普及+/提高 · 数论/容斥原理/快速幂)
- [代码源 #333 [R53F] LCM](https://competitive.awesomecangjie.com/dmy/solution/333.md) (提高 · 数论/离线查询/线段树)
- [代码源 #343 [R55C]简单数论题](https://competitive.awesomecangjie.com/dmy/solution/343.md) (提高 · 数论/质因数分解/筛法)
- [代码源 #358 [R57E] MyName](https://competitive.awesomecangjie.com/dmy/solution/358.md) (普及+/提高 · 数论/枚举)
- [代码源 #390 [R62F] 因数](https://competitive.awesomecangjie.com/dmy/solution/390.md) (普及+/提高 · 矩阵快速幂/质因数分解)
- [代码源 #466 [R75D] 频道校准](https://competitive.awesomecangjie.com/dmy/solution/466.md) (提高 · 数论/枚举/约数)
- [代码源 #135 [R22G]双路径极值差](https://competitive.awesomecangjie.com/dmy/solution/135.md) (NOI · 图论/并查集/Kruskal 重构树)
- [代码源 #274 [R44F] 事事顺](https://competitive.awesomecangjie.com/dmy/solution/274.md) (提高+/省选- · 数论/质因数分解/莫队)
- [代码源 #320 [R51F] 听取蛙声一片4](https://competitive.awesomecangjie.com/dmy/solution/320.md) (提高+/省选- · 组合数学/反射原理/数论)
- [代码源 #321 [R51G]组合数论](https://competitive.awesomecangjie.com/dmy/solution/321.md) (NOI · 数论/组合数学/生成函数)
- [代码源 #518 [R81G] 展板](https://competitive.awesomecangjie.com/dmy/solution/518.md) (提高+/省选- · 字符串/数论/平衡树)
- [代码源 #535 [R83F] 构造全球化](https://competitive.awesomecangjie.com/dmy/solution/535.md) (提高+/省选- · 数论/中国剩余定理/构造)
- [代码源 #627 树上的约数](https://competitive.awesomecangjie.com/dmy/solution/627.md) (省选/NOI- · 树形 DP/数论/质因数分解)

### 模运算、快速幂与矩阵 (12)

费马小定理逆元、快速幂以及线性递推的矩阵加速。

- [代码源 #77 [R13E] 合成球2](https://competitive.awesomecangjie.com/dmy/solution/77.md) (普及- · 计数/快速幂/费马小定理)
- [代码源 #59 [R10E] 知识点学习2](https://competitive.awesomecangjie.com/dmy/solution/59.md) (提高 · 树/拓扑排序计数/逆元)
- [代码源 #60 [R10F] 数字修改](https://competitive.awesomecangjie.com/dmy/solution/60.md) (提高 · 线段树/仿射变换/模运算)
- [代码源 #96 [R16F] 知识点学习3](https://competitive.awesomecangjie.com/dmy/solution/96.md) (提高 · 树/拓扑排序计数/树状数组)
- [代码源 #102 [R17F]wow2](https://competitive.awesomecangjie.com/dmy/solution/102.md) (提高 · 递推/矩阵快速幂)
- [代码源 #170 [R28C]最大操作数](https://competitive.awesomecangjie.com/dmy/solution/170.md) (提高 · 数学/模运算)
- [代码源 #182 [R30C]卡牌游戏](https://competitive.awesomecangjie.com/dmy/solution/182.md) (提高 · 数学/模运算)
- [代码源 #197 [R32F]染色游戏2](https://competitive.awesomecangjie.com/dmy/solution/197.md) (提高 · 状压 DP/矩阵快速幂/组合计数)
- [代码源 #301 [R48F]分配权值](https://competitive.awesomecangjie.com/dmy/solution/301.md) (提高 · 矩阵快速幂/图论)
- [代码源 #319 [R51E] 棋盘](https://competitive.awesomecangjie.com/dmy/solution/319.md) (普及+/提高 · 组合计数/数学/快速幂)
- [代码源 #401 [R64E] 4的倍数](https://competitive.awesomecangjie.com/dmy/solution/401.md) (普及+/提高 · 组合计数/逆元)
- [代码源 #621 [R86D]抽牌](https://competitive.awesomecangjie.com/dmy/solution/621.md) (提高 · 动态规划/概率/前缀和)

### 组合计数与容斥原理 (66)

预处理阶乘与逆元求组合数、二项式与容斥计数模型。

- [代码源 #27 [R5C] 众数](https://competitive.awesomecangjie.com/dmy/solution/27.md) (入门 · 计数)
- [代码源 #32 [R6B] MEX](https://competitive.awesomecangjie.com/dmy/solution/32.md) (入门 · 计数)
- [代码源 #34 [R6D] 数字矩阵](https://competitive.awesomecangjie.com/dmy/solution/34.md) (入门 · 二分/计数)
- [代码源 #36 [R6F] 异或问题](https://competitive.awesomecangjie.com/dmy/solution/36.md) (入门 · 字典树/计数)
- [代码源 #61 [R11A] 出现奇数次的偶数](https://competitive.awesomecangjie.com/dmy/solution/61.md) (入门 · 计数)
- [代码源 #463 [R75A] 灯](https://competitive.awesomecangjie.com/dmy/solution/463.md) (入门 · 模拟/计数)
- [代码源 #6 [R1F] 重复度不超过 k 的数](https://competitive.awesomecangjie.com/dmy/solution/6.md) (普及/提高- · 动态规划/组合数学)
- [代码源 #9 [R2C] 三元组](https://competitive.awesomecangjie.com/dmy/solution/9.md) (普及/提高- · 组合数学/排序)
- [代码源 #45 [R8C] 点名](https://competitive.awesomecangjie.com/dmy/solution/45.md) (普及- · 计数/字符串)
- [代码源 #158 [R26E]树上三元组](https://competitive.awesomecangjie.com/dmy/solution/158.md) (普及/提高- · 树/计数)
- [代码源 #196 [R32E] 回文串](https://competitive.awesomecangjie.com/dmy/solution/196.md) (普及+ · 树/位运算/计数)
- [代码源 #370 [R59E] 01序列](https://competitive.awesomecangjie.com/dmy/solution/370.md) (中等 · 前缀和/组合计数)
- [代码源 #413 [R66E] 安检](https://competitive.awesomecangjie.com/dmy/solution/413.md) (普及/提高- · 动态规划/组合数学)
- [代码源 #533 [R83D] 检查](https://competitive.awesomecangjie.com/dmy/solution/533.md) (普及+ · 动态规划/计数)
- [代码源 #48 [R8F] 括号子序列](https://competitive.awesomecangjie.com/dmy/solution/48.md) (提高 · 动态规划/计数/括号匹配)
- [代码源 #52 [R9D] 战队选人](https://competitive.awesomecangjie.com/dmy/solution/52.md) (提高 · 组合计数/组合数)
- [代码源 #54 [R9F] 硬币问题](https://competitive.awesomecangjie.com/dmy/solution/54.md) (提高 · 背包/计数/分块)
- [代码源 #58 [R10D] 合成球](https://competitive.awesomecangjie.com/dmy/solution/58.md) (提高 · 区间 DP/组合数)
- [代码源 #71 [R12E] 投票分组](https://competitive.awesomecangjie.com/dmy/solution/71.md) (提高 · 动态规划/组合数)
- [代码源 #108 [R18F]重排座位](https://competitive.awesomecangjie.com/dmy/solution/108.md) (提高 · 组合数学/容斥原理/生成函数)
- [代码源 #134 [R22F]子序列计数](https://competitive.awesomecangjie.com/dmy/solution/134.md) (提高 · 组合数学)
- [代码源 #146 [R24E]成环概率](https://competitive.awesomecangjie.com/dmy/solution/146.md) (提高 · 动态规划/概率/组合数学)
- [代码源 #150 [R25C]有序对](https://competitive.awesomecangjie.com/dmy/solution/150.md) (提高 · 计数/排序)
- [代码源 #167 [R27G] 山峰](https://competitive.awesomecangjie.com/dmy/solution/167.md) (提高 · 动态规划/计数/前缀和)
- [代码源 #178 [R29E] 矩形求和](https://competitive.awesomecangjie.com/dmy/solution/178.md) (普及+/提高 · 位运算/计数)
- [代码源 #185 [R30F]红蓝砖块](https://competitive.awesomecangjie.com/dmy/solution/185.md) (提高 · 组合数学/容斥原理)
- [代码源 #202 [R33E]表达式求和](https://competitive.awesomecangjie.com/dmy/solution/202.md) (提高+ · 组合数学/计数/前缀和)
- [代码源 #208 [R34E] 整数数组](https://competitive.awesomecangjie.com/dmy/solution/208.md) (普及+/提高 · 组合数学/动态规划)
- [代码源 #220 [R36E]出题组2](https://competitive.awesomecangjie.com/dmy/solution/220.md) (提高 · 组合数学/指数生成函数/递推)
- [代码源 #227 [R37F] 增长药剂](https://competitive.awesomecangjie.com/dmy/solution/227.md) (提高 · 组合数学/计数)
- [代码源 #235 [R38F] 魔塔](https://competitive.awesomecangjie.com/dmy/solution/235.md) (普及+/提高 · 组合数学/计数)
- [代码源 #236 [R38G] 花草园](https://competitive.awesomecangjie.com/dmy/solution/236.md) (提高+ · 枚举/容斥原理/计数)
- [代码源 #248 [R40E] Yet another counting problem](https://competitive.awesomecangjie.com/dmy/solution/248.md) (提高 · 动态规划/组合计数)
- [代码源 #254 [R41E]颜色题](https://competitive.awesomecangjie.com/dmy/solution/254.md) (提高 · 并查集/离线/计数)
- [代码源 #255 [R41F]幸运](https://competitive.awesomecangjie.com/dmy/solution/255.md) (提高 · 组合数学/斯特林数/生成函数)
- [代码源 #262 [R42G] 逆序对](https://competitive.awesomecangjie.com/dmy/solution/262.md) (提高+ · 生成函数/组合数学/欧拉五边形数定理)
- [代码源 #266 [R43D]序列(Hard ver.)](https://competitive.awesomecangjie.com/dmy/solution/266.md) (提高 · 排序/双指针/计数)
- [代码源 #268 [R43F]听取蛙声一片2](https://competitive.awesomecangjie.com/dmy/solution/268.md) (提高+ · 动态规划/组合数学/计数)
- [代码源 #284 [R46D]四元组](https://competitive.awesomecangjie.com/dmy/solution/284.md) (提高 · 枚举/计数)
- [代码源 #288 [R46G]贪吃鬼](https://competitive.awesomecangjie.com/dmy/solution/288.md) (提高+ · 动态规划/计数/组合数学)
- [代码源 #302 [R48G]子集求和](https://competitive.awesomecangjie.com/dmy/solution/302.md) (提高 · 组合数学/数据结构/离线)
- [代码源 #307 [R49E]三元逆序对](https://competitive.awesomecangjie.com/dmy/solution/307.md) (提高 · 组合数学/逆序对)
- [代码源 #314 [R50F]平衡数组](https://competitive.awesomecangjie.com/dmy/solution/314.md) (提高+ · 组合数学/生成函数/分拆)
- [代码源 #327 [R52F] RECALL](https://competitive.awesomecangjie.com/dmy/solution/327.md) (提高 · 树形 DP/组合计数)
- [代码源 #339 [R54F]可爱的多级括号序列](https://competitive.awesomecangjie.com/dmy/solution/339.md) (提高+ · 组合数学/生成函数/树)
- [代码源 #345 [R55E]精明与糊涂](https://competitive.awesomecangjie.com/dmy/solution/345.md) (提高 · 交互/组合数学)
- [代码源 #363 [R58D] 双胞胎周长](https://competitive.awesomecangjie.com/dmy/solution/363.md) (普及+/提高 · 数学/计数)
- [代码源 #414 [R66F] 集训](https://competitive.awesomecangjie.com/dmy/solution/414.md) (普及+/提高 · 线段树/组合数学)
- [代码源 #450 [R72F] 划分](https://competitive.awesomecangjie.com/dmy/solution/450.md) (提高 · 动态规划/组合计数)
- [代码源 #468 [R75F] 旋律编排](https://competitive.awesomecangjie.com/dmy/solution/468.md) (提高+ · 动态规划/计数)
- [代码源 #473 [R76E] 灯带](https://competitive.awesomecangjie.com/dmy/solution/473.md) (提高 · 动态规划/计数/组合数学)
- [代码源 #515 [R80D] 三元组计数](https://competitive.awesomecangjie.com/dmy/solution/515.md) (普及+/提高 · 枚举/前缀和/计数)
- [代码源 #522 [R81D] 货物](https://competitive.awesomecangjie.com/dmy/solution/522.md) (普及+/提高 · 双指针/计数)
- [代码源 #526 [R82D] 控制](https://competitive.awesomecangjie.com/dmy/solution/526.md) (提高 · 计数/哈希)
- [代码源 #528 [R82F] 擂台](https://competitive.awesomecangjie.com/dmy/solution/528.md) (提高+ · 区间 DP/计数)
- [代码源 #580 [R85F]峰](https://competitive.awesomecangjie.com/dmy/solution/580.md) (提高 · 动态规划/树状数组/计数)
- [代码源 #581 [R85E]交换](https://competitive.awesomecangjie.com/dmy/solution/581.md) (提高 · 模拟/排序/组合计数)
- [代码源 #624 字盘](https://competitive.awesomecangjie.com/dmy/solution/624.md) (提高 · 组合计数/字符串)
- [代码源 #636 拆桥](https://competitive.awesomecangjie.com/dmy/solution/636.md) (提高 · 树/计数)
- [代码源 #113 [R19E]区间和](https://competitive.awesomecangjie.com/dmy/solution/113.md) (提高+/省选- · 组合数学/计数)
- [代码源 #127 [R21F]二分图计数](https://competitive.awesomecangjie.com/dmy/solution/127.md) (提高+/省选- · 图论/二分图/计数)
- [代码源 #346 [R55F]异或的下传](https://competitive.awesomecangjie.com/dmy/solution/346.md) (省选 · 树/树形 DP/位运算)
- [代码源 #426 [R68F] 求和](https://competitive.awesomecangjie.com/dmy/solution/426.md) (提高+/省选- · 组合数学/容斥原理)
- [代码源 #511 [R80F] 标签](https://competitive.awesomecangjie.com/dmy/solution/511.md) (提高+/省选- · 字符串/计数)
- [代码源 #517 [R81F] 营地](https://competitive.awesomecangjie.com/dmy/solution/517.md) (提高+/省选- · 树形 DP/计数)
- [代码源 #637 小票](https://competitive.awesomecangjie.com/dmy/solution/637.md) (提高+/省选- · 动态规划/状态压缩/计数)

### 生成函数、反演与概率 (2)

莫比乌斯反演、形式幂级数生成函数与期望概率计算。

- [代码源 #214 [R35E]锦标赛](https://competitive.awesomecangjie.com/dmy/solution/214.md) (普及+/提高 · 概率/动态规划/数学)
- [代码源 #128 [R21G]期望排名](https://competitive.awesomecangjie.com/dmy/solution/128.md) (提高+/省选- · 概率/数学期望/离线)
