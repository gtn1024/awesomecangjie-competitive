---
title: '[R6B] MEX'
---

> 数据规模：$1 \le n \le 10^5$，$0 \le A_i \le 10^9$，$A_i$ 互不相等。

## 思路

$0 \sim n$ 共 $n + 1$ 个数，而集合只有 $n$ 个元素，所以 $\text{MEX}$ 一定不超过 $n$。

标记所有满足 $A_i \le n$ 的元素，然后从 $0$ 开始找第一个未被标记的数即可。

复杂度：时间 $O(n)$，空间 $O(n)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

<<< ./solution.cj

</details>
