---
title: '[R2D] 倍数问题'
---

> 数据规模：$1 \le n,q \le 10^6$，$1 \le a_i,x_i \le 5 \times 10^5$。

## 思路

记 $num[v]$ 为 $a$ 中值为 $v$ 的项数，则询问 $x$ 的答案是 $\sum_{j \text{ 是 } x \text{ 的倍数}} num[j]$。

对每个 $x$ 暴力枚举倍数会超时，改为类似 **埃氏筛** 的预处理：对每个 $i$，累加 $num[i], num[2i], num[3i], \dots$ 得到 $ans[i]$。总枚举量约为 $A(1+\frac12+\frac13+\dots) = O(A \log A)$，$A = 5 \times 10^5$ 时约 $6 \times 10^6$ 次加法。

之后每个询问 $O(1)$ 回答。

复杂度：时间 $O(n + A \log A + q)$，空间 $O(A)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

<<< ./solution.cj

</details>

要点：

- 值域只有 $5 \times 10^5$，直接开数组计数，不需要排序或哈希。
- 询问有 $10^6$ 个，每个答案直接用 `println` 输出。
