---
title: '[R70D] 溯源'
---

## 思路

先化简 $f(x)$。按二进制展开 $x = \sum_j c_j 2^j$（$c_j \in \{0, 1\}$），则 $\lfloor x/2^i \rfloor = \sum_{j \ge i} c_j 2^{j-i}$，所以

$$
f(x) = \sum_j c_j (2^j + 2^{j-1} + \cdots + 1) = \sum_j c_j (2^{j+1} - 1) = 2x - \operatorname{popcount}(x)
$$

其中 $\operatorname{popcount}(x)$ 是 $x$ 的二进制中 1 的个数。

**反向链**。$f$ 严格递增，且 $x \le f(x) < 2x$（等号仅当 $x = 1$），因此给定 $y$，满足 $f(x) = y$ 的 $x$ **至多一个**：若存在，则 $y/2 < x < y$（$x = 1$ 时是自身原像）。所以从 $y$ 出发不断求原像，路径唯一，且每一步数值至少减半，链长 $O(\log y)$。能到达 $y$ 的初始值必然在这条反向链上，链上最小元素（即链尾）就是答案；若某个值没有原像，它本身就是答案（不操作也满足条件）。

**求原像**。由 $y = 2x - \operatorname{popcount}(x)$ 得 $x = (y + \operatorname{popcount}(x))/2$。枚举 $pc = \operatorname{popcount}(x) \in [1, 60]$（$x \le y \le 10^{18} < 2^{60}$）：要求 $y + pc$ 为偶数，即 $pc \equiv y \pmod 2$，只需枚举约 30 个同奇偶的值；算出 $c = (y + pc)/2$ 后检查 $\operatorname{popcount}(c) = pc$ 即可。

复杂度：链长与 popcount 枚举都是 $O(\log y)$，每次枚举内 popcount 为 $O(1)$ 位运算，总复杂度 $O(\log^2 y)$，空间 $O(1)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

<<< ./solution.cj

</details>
