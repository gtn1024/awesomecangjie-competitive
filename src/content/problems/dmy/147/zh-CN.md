---
title: '[R24F]炮台防御'
---

> 对于 $100\%$ 的数据，$1 \le n \le 5 \times 10^5$，$0 \le a_i \le 5 \times 10^5$，$0 \le b_i \le 5 \times 10^5 + 1$。

## 思路

先求出初始状态下每个节点被多少座炮台覆盖，记为 $c_v$（节点 $u$ 的炮台覆盖 $v$ 当且仅当 $\operatorname{dist}(u,v) \le a_u$）。

定义需求差 $d_v = b_v - c_v$。每次询问只新增一座炮台，任何一个节点的覆盖数最多增加 $1$，所以**只要存在 $d_v \ge 2$ 的节点，无论新炮台放在哪里、半径多大都无法满足**——此时所有答案都是 $-1$，按题意用节点编号 $i$ 代替答案参与异或与求和。

若所有 $d_v \le 1$，记 $D = \{v \mid d_v = 1\}$，即需要新炮台覆盖的节点。若 $D$ 为空，初始就已全部防御充足，答案全为 $0$。否则在节点 $i$ 放新炮台时，$D$ 中每个点都必须被覆盖，最小半径就是：

$$R_i = \max_{v \in D} \operatorname{dist}(i, v)$$

于是问题拆成两部分：求初始覆盖数 $c_v$，以及求每个点到点集 $D$ 的最远距离。

**求 $c_v$（重心分解）**。对每个重心 $c$，统计路径经过 $c$ 的点对 $(u, v)$。此时 $\operatorname{dist}(u,v) = \operatorname{dist}(u,c) + \operatorname{dist}(c,v)$，$u$ 覆盖 $v$ 当且仅当 $a_u \ge \operatorname{dist}(u,c) + \operatorname{dist}(c,v)$，即

$$\mathrm{key}_u = a_u - \operatorname{dist}(u,c) \ge \operatorname{dist}(c,v)$$

做法：先以 $c$ 为根 DFS 一遍，记录每个点到 $c$ 的距离与先序编号。把整个连通块所有点的 $\mathrm{key}$ 放进桶里做**后缀和**（桶下标是到 $c$ 的距离，$\mathrm{key} > maxd$ 的直接计入大桶），于是 $\mathrm{hist}[t]$ 就是 $\mathrm{key} \ge t$ 的点数，对每个 $v$ 累加 $\mathrm{hist}[\operatorname{dist}(c,v)]$。再对 $c$ 的每个子树单独做一遍同样的统计并**减去**——同子树内的点对路径不经过 $c$，会在更深层的重心处被统计，不能算在这一层。这样每对 $(u, v)$（含 $u = v$）恰好在一个重心处被计入一次，得到的就是 $c_v$。

**求 $R_i$（点集直径）**。树上有经典性质：任意点到点集 $D$ 的最远距离，一定取在 $D$ 的直径端点处。任取 $s_1 \in D$，从 $s_1$ 出发找到 $D$ 中距离最远的点 $s_2$，再从 $s_2$ 出发找到 $D$ 中距离最远的点 $s_3$，则 $(s_2, s_3)$ 就是 $D$ 的一条直径，且 $R_i = \max(\operatorname{dist}(i, s_2), \operatorname{dist}(i, s_3))$。三次 DFS 即可求出。

## 复杂度

重心分解每层对整个连通块做常数遍线性扫描，共 $O(\log n)$ 层，总时间复杂度 $O(n \log n)$，空间 $O(n)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

<<< ./solution.cj

</details>
