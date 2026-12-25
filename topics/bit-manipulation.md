# 仓颉位运算专题

- 专题简介: 覆盖按位独立拆贡献、前缀异或、掩码构造与二进制位工具技巧，总结仓颉 64 位整数移位规则、运算符优先级与常见越界陷阱。
- 覆盖题数: 17 题
- 难度分布: 入门 1 / 普及 6 / 提高 7 / 省选 / NOI 3
- 涵盖标签: 位运算, 异或, 按位计数, 二进制
- 网页版链接: https://competitive.awesomecangjie.com/topics/bit-manipulation/

利用二进制每一位相互独立的性质，可以把很多看似需要枚举所有数对的题目化简为 $O(\log V)$ 轮线性扫描。在仓颉中直接用 `Int64` / `UInt64` 做位运算非常高效，但有几处语言规则必须留意。

## 仓颉实现要点

- **显式 64 位掩码**：构造第 $k$ 位掩码时写 `Int64(1) << k`（或带后缀 `1u64 << k`），表意清晰且不依赖默认字面量推导。
- **常用位技巧直接可用**：`x & (-x)`（`lowbit`）、`x & (x - 1)`（消去最低位的 `1`）、`(x >> k) & 1`（取第 $k$ 位）在 `Int64` 上均与 C++ 语义一致。
- **轻量 `msb` / `ctz` 辅助函数**：当需要快速求最高位 `1`（`msb`）或尾部零个数（`ctz`）时，可用二分步长（32 / 16 / 8 / 4 / 2 / 1）写一个 10 行以内的小函数，时间严格 $O(1)$。

## 常见踩坑

1. **位运算与比较运算符务必加括号**：务必写成 `((x >> k) & 1) == 1` 或 `(a & x) != x`，不要漏掉外层括号导致表达式结合出错或编译报错。
2. **移位位数越界会直接报错**：仓颉对 `<<` 和 `>>` 的右操作数做严格范围检查；对 64 位整数若出现移位位数 $< 0$ 或 $\ge 64$（如 `1 << 64` 或计算得到 `d = -1` 后直接 `1 << d`），会在运行时抛出异常，边界情况需先 `if` 保护。
3. **区分有符号与无符号右移**：对 `Int64` 执行 `>>` 是**算术右移**（高位补符号位），若题目涉及 64 位全掩码或第 63 位（符号位）参与逻辑右移，应改用 `UInt64`。

## 精选代表题

- [代码源 #23 [R4E] 区间异或和](https://competitive.awesomecangjie.com/dmy/solution/23.md) (入门): 前缀异或 + 按位拆贡献入门范例，将 $O(n^2)$ 区间枚举降至 $O(n \log V)$。
- [代码源 #88 [R15D] 二维异或和](https://competitive.awesomecangjie.com/dmy/solution/88.md) (普及/提高-): 逐位前缀和统计区间异或和，展示掩码 `1 << b` 与按位独立拆分的标准模板。
- [代码源 #573 灯光师](https://competitive.awesomecangjie.com/dmy/solution/573.md) (普及+/提高): 超集单调性与 61 个候选掩码构造，示范仓颉 `Int64` 移位、`msb`/`ctz` 位工具函数与快读写法。

## 分组题单

### 按位独立与异或统计 (5)

逐位拆解贡献、前缀异或和以及按位统计区间内 $0/1$ 配对数。

- [代码源 #23 [R4E] 区间异或和](https://competitive.awesomecangjie.com/dmy/solution/23.md) (入门 · 位运算/前缀和)
- [代码源 #88 [R15D] 二维异或和](https://competitive.awesomecangjie.com/dmy/solution/88.md) (普及/提高- · 位运算/前缀和/按位计数)
- [代码源 #173 [R28F]矩形异或](https://competitive.awesomecangjie.com/dmy/solution/173.md) (提高 · 线性代数/高斯消元/异或)
- [代码源 #191 [R31F]矩形求和2](https://competitive.awesomecangjie.com/dmy/solution/191.md) (提高+ · 位运算/前缀和/分治)
- [代码源 #369 [R59D] 数组查询](https://competitive.awesomecangjie.com/dmy/solution/369.md) (普及+/提高 · 前缀和/位运算)

### 二进制构造与掩码技巧 (3)

高低位操作、超集/子掩码性质判定与位掩码批量筛选。

- [代码源 #326 [R52E] RECAL](https://competitive.awesomecangjie.com/dmy/solution/326.md) (普及- · 交互/二进制/构造)
- [代码源 #573 灯光师](https://competitive.awesomecangjie.com/dmy/solution/573.md) (普及+/提高 · 位运算/贪心/构造)
- [代码源 #638 联动灯组](https://competitive.awesomecangjie.com/dmy/solution/638.md) (省选/NOI- · 位运算/贪心/差分)

### 综合位运算 (9)

- [代码源 #130 [R22B]数字圆环](https://competitive.awesomecangjie.com/dmy/solution/130.md) (普及/普及+ · 数学/位运算)
- [代码源 #196 [R32E] 回文串](https://competitive.awesomecangjie.com/dmy/solution/196.md) (普及+ · 树/位运算/计数)
- [代码源 #332 [R53E] 异或求和](https://competitive.awesomecangjie.com/dmy/solution/332.md) (普及- · 数学/位运算)
- [代码源 #436 [R70D] 溯源](https://competitive.awesomecangjie.com/dmy/solution/436.md) (普及/提高- · 数学/位运算)
- [代码源 #178 [R29E] 矩形求和](https://competitive.awesomecangjie.com/dmy/solution/178.md) (普及+/提高 · 位运算/计数)
- [代码源 #226 [R37E] 走亲访友](https://competitive.awesomecangjie.com/dmy/solution/226.md) (提高 · 最短路/动态规划/位运算)
- [代码源 #336 [R54C]切割圆](https://competitive.awesomecangjie.com/dmy/solution/336.md) (提高 · 滑动窗口/位运算)
- [代码源 #308 [R49F]集合](https://competitive.awesomecangjie.com/dmy/solution/308.md) (省选 · 数据结构/树状数组/位运算)
- [代码源 #346 [R55F]异或的下传](https://competitive.awesomecangjie.com/dmy/solution/346.md) (省选 · 树/树形 DP/位运算)
