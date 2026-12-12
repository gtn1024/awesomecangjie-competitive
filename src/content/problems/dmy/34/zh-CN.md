---
title: '[R6D] 数字矩阵'
---

## 思路

$A_i, B_i \le 2 \times 10^4$，乘积值域只有 $4 \times 10^8$，按值域计数。

用 `cntA[x]` 表示 $A$ 中等于 $x$ 的个数，`prefCnt[x]`、`prefSum[x]` 分别表示 $B$ 中 $\le x$ 的个数与和。对阈值 $v$，乘积 $\le v$ 的个数与和为

$$\sum_{a} cntA[a] \times prefCnt[v/a], \qquad \sum_{a} cntA[a] \times a \times prefSum[v/a]$$

每次 $O(2 \times 10^4)$，可配合二分求第 $k$ 小值。

设 $v_1$ 为第 $L$ 小的值、$v_2$ 为第 $R$ 小的值，$f(x)$、$g(x)$ 分别为乘积 $\le x$ 的个数与和：

- $v_1 = v_2$ 时答案为 $(R - L + 1) \times v_1$；
- 否则答案为 $(f(v_1) - L + 1) \times v_1 + (R - f(v_2 - 1)) \times v_2 + (g(v_2 - 1) - g(v_1))$。

复杂度：时间 $O((n + m + V) \log V)$（$V = 2 \times 10^4$），空间 $O(V)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

<<< ./solution.cj

</details>
