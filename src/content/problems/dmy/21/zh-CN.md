---
title: '[R4C] 因式分解'
---

> 数据规模：$1 \le n \le 10^4$，$2 \le A_i \le 10^6$。

## 思路

多个整数乘积的因式分解，等价于对每个整数分解后把相同质因数的指数相加。

对每个 $A_i$ 用 $2$ 开始递增试除，直到 $i \times i > x$；因子 $i$ 被完全除尽后记下指数 $k$，累加到 $cnt[i]$。若最后剩余 $x > 1$，说明它是一个大于 $\sqrt{A_i}$ 的质因子，累加到 $cnt[x]$。

最后从小到大输出所有 $cnt[i] \neq 0$ 的 $i$ 与 $cnt[i]$ 即可。

复杂度：时间 $O(n\sqrt V + V)$（$V = \max A_i$），空间 $O(V)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

<<< ./solution.cj

</details>
