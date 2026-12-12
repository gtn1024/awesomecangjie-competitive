---
title: '[R47F]消除电荷'
---

> 数据规模：$1 \le n \le 2 \times 10^5$，$1 \le p_i < i$，$|a_i| \le 5 \times 10^7$。

## 思路

记 $b_x$ 为操作前节点 $x$ 的子树电荷和，并令初始健康程度为：

$$
H=\sum_{x=1}^{n}|b_x|.
$$

消除节点 $u$ 的电荷 $a_u$ 后，只有 $u$ 到根路径上的节点包含 $u$，这些节点的子树和会从 $b_x$ 变成 $b_x-a_u$。其他节点的贡献不变。因此：

$$
\operatorname{ans}_u
=H-\sum_{x\in \operatorname{Anc}(u)}|b_x|
+\sum_{x\in \operatorname{Anc}(u)}|b_x-a_u|,
$$

其中 $\operatorname{Anc}(u)$ 包含 $u$ 自身。

由于 $p_i<i$，先令 $b_i=a_i$，再按编号从大到小把 $b_i$ 加给父亲，就能在线性时间内求出全部子树和。

接着 DFS 整棵树，并动态维护当前根到节点路径上的所有 $b_x$。将全部 $b_x$ 离散化，用两棵树状数组分别维护每个值的出现次数与数值之和；进入节点时加入它的 $b_x$，离开时删除。同时维护路径长度 $d$、路径元素总和 $S$ 与路径绝对值之和 $A$。

处理节点 $u$ 时令 $z=a_u$。查询得到路径上满足 $b_x\le z$ 的元素个数 $c$ 与元素和 $L$，则：

$$
\begin{aligned}
\sum_{x\in \operatorname{Anc}(u)}|b_x-z|
&=zc-L+(S-L)-z(d-c).
\end{aligned}
$$

把这个值与当前的 $A$ 代入上式即可得到 $\operatorname{ans}_u$。DFS 用显式栈记录进入、离开事件，避免树退化成链时产生过深递归。

## 复杂度

时间复杂度 $O(n\log n)$，空间复杂度 $O(n)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

<<< ./solution.cj

</details>
