---
title: '[R6E] 树上求和'
---

## 思路

先以 1 为根做一次 DFS：维护每个节点的深度（到根距离）`dist`、子树权值和 `sum`，并算出根节点的答案 $ans_1 = \sum a_i \times dist_i$。

换根转移：设 $x$ 是 $y$ 的父节点，边权为 $w$，把根从 $x$ 换到 $y$ 时，$y$ 子树内的节点（权值和 $sum[y]$）到根的距离减少 $w$，其余节点（权值和 $total - sum[y]$）到根的距离增加 $w$，因此

$$ans_y = ans_x + w \times (total - sum[y]) - w \times sum[y]$$

再做一次 DFS 按上式递推所有节点的答案。

复杂度：时间 $O(n)$，空间 $O(n)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

<<< ./solution.cj

</details>
