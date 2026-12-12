---
title: '[R22G]双路径极值差'
---

> 数据规模：$1 \le n \le 4 \times 10^4$，$1 \le m \le 2 \times 10^5$，图为无向连通图。

## 思路

记

$$
A(i,j)=\min_{P:i\leadsto j}\max_{v\in P}v,\qquad
B(i,j)=\max_{P:i\leadsto j}\min_{v\in P}v.
$$

题目中的两条路径可以独立选择，所以

$$
f(i,j)=A(i,j)-B(i,j).
$$

当 $i<j$ 时，$\left\lfloor i/j\right\rfloor=0$；当 $i=j$ 时，$f(i,i)=0$。因此把两个不同端点记为 $a<b$，原式等于

$$
\sum_{1\le a<b\le n}f(a,b)\left\lfloor\frac ba\right\rfloor.
$$

### 两棵 Kruskal 重构树

按编号从小到大加入顶点。加入 $v$ 时，新建权值为 $v$ 的虚点，把原顶点 $v$ 和所有相邻的已加入连通块的根接到该虚点下；相邻连通块要用并查集去重。所得重构树中，原顶点 $i,j$ 的最近公共祖先权值恰为 $A(i,j)$。

同理，按编号从大到小加入顶点，可以得到另一棵重构树，其中 $i,j$ 的最近公共祖先权值为 $B(i,j)$。

令树边长度为两端权值之差的绝对值，分别记两棵树上原顶点间的距离为 $d_\uparrow(i,j)$ 和 $d_\downarrow(i,j)$。沿树上路径的权值单调变化，因此

$$
d_\uparrow(i,j)=2A(i,j)-i-j,
$$

$$
d_\downarrow(i,j)=i+j-2B(i,j).
$$

两式相加可得

$$
2f(i,j)=d_\uparrow(i,j)+d_\downarrow(i,j).
$$

问题于是转化为：分别在两棵静态树上计算

$$
\sum_{1\le a<b\le n}
\left\lfloor\frac ba\right\rfloor d(a,b),
$$

最后把两棵树的结果相加并除以 $2$。

### 拆分整除权重

利用

$$
\left\lfloor\frac ba\right\rfloor
=\sum_{\substack{k\ge 1\\ka\le b}}1,
$$

固定 $a$ 后，每个倍数阈值 $L=ka$ 都需要查询

$$
\sum_{b\ge L}d(a,b).
$$

从 $n$ 到 $1$ 枚举阈值 $L$，在数据结构中加入原顶点 $L$。此时已加入的点正好是所有编号不小于 $L$ 的点。对 $L$ 的每个约数 $a$ 查询一次到当前点集的距离和，就覆盖了全部 $(a,k)$。查询总数为

$$
\sum_{a=1}^{n}\left\lfloor\frac na\right\rfloor=O(n\log n).
$$

### 质心分解维护距离和

对重构树做质心分解。对每个原顶点保存其质心祖先链，以及到每个质心的距离和所在分支编号。

对每个质心 $c$ 维护当前已加入点的数量 $cnt_c$ 与到 $c$ 的距离和 $sum_c$；对质心删除后形成的每个分支维护同样的信息。加入顶点时沿质心祖先链更新这些量。

查询顶点 $x$ 到所有已加入点的距离和时，对质心祖先链上的每个 $c$ 加上

$$
sum_c+cnt_c\cdot d(x,c),
$$

再减去与 $x$ 位于 $c$ 同一分支的对应统计量。这样每一对点只会在它们质心分解路径首次分开的层被统计一次，单次加入和查询均为 $O(\log n)$。

## 复杂度

两棵重构树各有 $2n$ 个节点。时间复杂度为 $O((n+m)\alpha(n)+n\log^2 n)$，空间复杂度为 $O(m+n\log n)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

<<< ./solution.cj

</details>
