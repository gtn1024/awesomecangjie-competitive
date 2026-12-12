---
title: '[R68E] 尖塔'
---

> 数据规模：$1 \le n \le 2 \times 10^5$，$1 \le HP \le 10^{15}$，$1 \le hp \le 10^9$，$1 \le D, S, u_i, v_i, k_i, w_i \le 10^9$。

## 思路

设获胜所需打击牌数为 $T = \lceil HP / S \rceil$。若 $\sum \min(u_i, k_i) < T$，必然无解。

假设在第 $j$ 回合击杀邪教徒，则只有前 $j$ 回合会受到攻击。第 $i$ 回合打出 $s_i$ 张打击牌时，防御牌打到 $d_i = \min(v_i, k_i - s_i)$ 张永远最优（防御不会带来任何副作用），该回合受到的伤害为

$$\text{dam}_i(s_i) = \max(w_i - D \cdot d_i, 0)$$

记 $\delta_i(s) = \text{dam}_i(s - 1) - \text{dam}_i(s) \ge 0$，即第 $i$ 回合打出的第 $s$ 张打击牌带来的边际伤害。于是前 $j$ 回合的总伤害为

$$\sum_{i \le j}\text{dam}_i(s_i) = \underbrace{\sum_{i \le j}\text{dam}_i(0)}_{\text{base}(j)} + \sum_{i \le j}\sum_{s = 1}^{s_i} \delta_i(s)$$

**边际序列的结构**。令 $a_i = \lceil w_i / D \rceil$ 为完全格挡本回合攻击所需防御牌数，$u'_i = \min(u_i, k_i)$ 为本回合最多可打的打击牌数。逐项计算可得 $\delta_i(1), \dots, \delta_i(u'_i)$ 的形态：

- 前 $z_i = \max(0, \min(u'_i, k_i - \min(v_i, a_i)))$ 项为 $0$：这些打击牌完全免费，因为要么防御牌还没打满，要么伤害已被完全格挡；
- 之后至多一个部分值 $\varepsilon_i = w_i - D(a_i - 1) \in (0, D]$，当且仅当 $a_i \le v_i$ 且 $k_i \ge a_i$ 且 $u'_i \ge k_i - a_i + 1$（即格挡刚好被这张打击牌破坏）；
- 剩余项全部为 $D$。

每回合的边际序列单调不减，因此「在每回合取前缀」的约束下选取 $T$ 张打击牌的最小边际伤害和，等价于直接取**全局最小的 $T$ 个边际值**之和。

**枚举击杀回合**。随着 $j$ 增大，$\text{base}(j)$ 单调不减（新增回合至少承受 $\text{dam}_j(0)$ 点伤害），而可用的打击位变多，$T$ 个最小边际值之和单调不增。令 $F_j$ 为前 $j$ 回合免费打击位总数，则：

- 若 $F_j \ge T$，边际代价为 $0$，此后总伤害只随 $j$ 增加，无需继续扫描；
- 否则还需 $R = T - F_j$ 个付费打击位：设前 $j$ 回合共有 $p$ 个部分值 $\varepsilon$（总和 $\text{sum}\varepsilon$），若 $R \le p$，代价为前 $R$ 小的 $\varepsilon$ 之和；否则为 $\text{sum}\varepsilon + (R - p) \cdot D$。

因此只需按回合顺序扫描一次：用 Fenwick 树维护已出现 $\varepsilon$ 的计数与和（值域压缩后支持查第 $R$ 小及前缀和），实时维护 $\text{base}, F, p$，在 $\sum u'_i \ge T$ 的第一个回合起计算总伤害并取最小值，遇到 $F_j \ge T$ 即可提前结束。

最后若最小总伤害 $\le hp - 1$，答案为 $hp - $ 最小总伤害；否则输出 $-1$。注意 $(R - p) \cdot D$ 可能超出 Int64 范围，超出部分只需饱和截断（任何超过 $hp$ 的总伤害都等价于失败）。

复杂度：时间 $O(n \log n)$，空间 $O(n)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

<<< ./solution.cj

</details>
