---
title: '[R5D] 数字变异'
---

## 思路

$n$ 可达 $10^{100000}$，以字符串读入并求数位和。变异一次后结果不超过 $9 \times 10^5 + m \le 1.9 \times 10^6$，之后每次变异的结果也始终在 $10^6$ 量级，因此过程中出现的数字种类有限，序列必然进入循环。

用 `first[x]` 记录数字 $x$ 最早在第几次变异后被产生。模拟过程中一旦产生一个之前出现过的数字 $y$，说明从 `first[y]` 到当前步之间是一个长度为 `len = steps - first[y]` 的循环，剩下的 `k - steps` 步只需再走 `(k - steps) % len` 步即可。

复杂度：时间 $O(\text{len}(n) + \min(k, 2 \times 10^6))$，空间 $O(2 \times 10^6)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

<<< ./solution.cj

</details>
