---
title: '[R6F] 异或问题'
---

## 思路

$\text{popcount}(A_i) \le 30$，按 $A_j$ 的 popcount 把后缀值分层维护：为每个 $p \in [0, 30]$ 建一棵 01 字典树，只插入 $\text{popcount}(A_j) = p$ 的值。

从右往左扫描 $i$，扫描到位置 $i$ 时，第 $p$ 棵字典树里恰好是「$j \ge i$ 且 $\text{popcount}(A_j) = p$」的所有 $A_j$。对 $p \ge \text{popcount}(A_i)$ 的每棵树查询「$A_i \oplus x > X$ 的 $x$ 个数」，累加到 $ans[i]$；然后把 $A_i$ 插入第 $\text{popcount}(A_i)$ 棵树。

字典树查询按位比较：从高位到低位，若 $X$ 当前位为 $0$，则 $A_i \oplus x$ 当前位为 $1$ 的分支全部满足（子树计数直接计入答案），继续沿与 $X$ 相同位的分支走。

复杂度：时间 $O(n \log^2 V)$（$V = \max A_i$，实际每轮查询可在无值时提前结束），空间 $O(n \log V)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

<<< ./solution.cj

</details>
