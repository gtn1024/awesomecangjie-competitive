---
title: '[R29F] 好树'
---

> 数据规模：$n \le 2000$，$1 \le d_i \le n$，$2 \le P \le 10^9$。

## 思路

对每个节点 $u$ 与每个可能取值 $x \in [1, n]$ 做树形 DP。记 $A_u = x$ 时：

- $f_u(x)$：$u$ 的子树内合法赋值方案数；
- $g_u(x)$：所有合法方案中，子树节点权值和的总和；
- $h_u(x)$：所有合法方案中，子树节点权值和的**平方**的总和。

三者均对 $P$ 取模。先求后序遍历，自底向上合并。节点 $u$ 固定取值 $x$ 时，初始只有 $u$ 自己的贡献：$cnt = 1$，$sum = x$，$sq = x^2$。对每个儿子 $v$，边约束 $|A_u - A_v| \le d_u + d_v$ 给出 $v$ 的可取区间 $[\max(1, x - d_u - d_v),\ \min(n, x + d_u + d_v)]$。对 $f_v, g_v, h_v$ 预处理前缀和，即可 $O(1)$ 求出区间上的：

$$C = \sum_y f_v(y),\quad S = \sum_y g_v(y),\quad Q = \sum_y h_v(y)$$

把子树 $v$ 挂到 $u$ 上时，新权和等于原权和加上子树权和，于是：

$$cnt' = cnt \cdot C,\quad sum' = sum \cdot C + cnt \cdot S,\quad sq' = sq \cdot C + 2 \cdot sum \cdot S + cnt \cdot Q$$

（$sq'$ 由 $(T + T_v)^2 = T^2 + 2TT_v + T_v^2$ 对方案逐项求和得到。）

最后答案即 $\sum_x h_{root}(x) \bmod P$，因为 $(\sum_u A_u)^2$ 恰好就是整棵树的权值和平方。

## 复杂度

每个节点对每个取值做常数次区间查询，而所有节点的儿子数之和为 $n - 1$，故总时间复杂度 $O(n^2)$，空间复杂度 $O(n^2)$，$n \le 2000$ 时完全可行。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

<<< ./solution.cj

</details>
