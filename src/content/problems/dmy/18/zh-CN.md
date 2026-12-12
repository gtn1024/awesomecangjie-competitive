---
title: '[R3F] 平均数和'
---

> 数据规模：$1 \le n \le 5 \times 10^5$，$1 \le A_i,x \le 2 \times 10^6$。

## 思路

令 $B_i = A_i - x$，则 $avg(l,r) \ge x \iff \sum_{i=l}^r B_i \ge 0$。设 $SB$、$SA$ 分别为 $B$、$A$ 的前缀和，条件等价于 $SB(r) \ge SB(l-1)$。

枚举右端点 $r$，满足条件的左端点 $l$ 对应 $j = l-1 \in [0, r-1]$ 且 $SB(j) \le SB(r)$。区间和 $SA(r) - SA(j)$ 对答案的总贡献为：

$$\sum_{j} (SA(r) - SA(j)) = SA(r) \times cnt - \sum_j SA(j)$$

其中 $cnt$ 与 $\sum_j SA(j)$ 分别是满足 $SB(j) \le SB(r)$ 的 $j$ 的数量与 $SA$ 之和。把 $SB$ 值离散化后用两棵 **树状数组** 分别维护这两个量，每步先插入 $j = r-1$ 再查询。

复杂度：时间 $O(n \log n)$，空间 $O(n)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

<<< ./solution.cj

</details>

要点：

- $SA(r)$ 可达 $10^{12}$，前缀和数组用 `Int64`；答案按模 $998244353$ 计算，树状数组里存 $SA(j) \bmod MOD$ 即可。
- 比较 $avg \ge x$ 用 $SB(r) \ge SB(j)$ 的整数比较，避免浮点。
- 每轮先插入 $j = r-1$ 再查询，保证只统计 $j \le r-1$（即非空区间）。
