---
title: '[R5C] 众数'
---

> 数据规模：$1 \le n \le 10^6$，$1 \le A_i \le 10^7$。

## 思路

用数组 $cnta[x]$ 统计数字 $x$ 在 $A$ 中的出现次数，那么 $B[i] = cnta[A[i]]$。

再用数组 $cntb[y]$ 统计 $B$ 中每个值 $y$ 的出现次数，$y$ 的范围是 $1 \sim n$（出现次数不可能超过 $n$）。$B$ 的众数就是使 $cntb[y]$ 最大的 $y$；扫描时用 `>=` 更新答案，即可在平局时取到最大的 $y$。

复杂度：时间 $O(n + V)$（$V = \max A_i$），空间 $O(V)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

<<< ./solution.cj

</details>
