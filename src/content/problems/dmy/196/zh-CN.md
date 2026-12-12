---
title: '[R32E] 回文串'
---

> 数据规模：$n \le 2 \times 10^5$，边上的字母均为小写英文字母。

## 思路

一个字符串能重排成回文串，当且仅当其中出现次数为奇数的字符至多有**一个**。因此只需要关心路径上每个字母出现次数的奇偶性，用 26 位二进制掩码表示：第 $c$ 位为 1 表示字母 $c$ 出现奇数次。

把树以 1 为根，令 $\text{mask}(x)$ 表示根到 $x$ 路径上字母奇偶性构成的掩码。那么 $u \to v$ 路径的掩码就是 $\text{mask}(u) \oplus \text{mask}(v)$，路径 $(u, v)$ 是好路径当且仅当

$$\operatorname{popcount}(\text{mask}(u) \oplus \text{mask}(v)) \le 1$$

即 $\text{mask}(v)$ 属于集合 $\{\text{mask}(u)\} \cup \{\text{mask}(u) \oplus 2^c \mid c = 0 \dots 25\}$，一共 27 个目标值。

于是先用一次 DFS 求出所有 $\text{mask}(x)$，再用哈希表统计每个掩码的出现次数。对每个节点 $u$，累加这 27 个目标掩码的出现次数，即为满足条件的 $v$ 的总数；其中 $\text{mask}(v) = \text{mask}(u)$ 时 $v = u$ 也满足条件，题目要求 $v \ne u$，所以最后再减 1。

DFS 用显式栈迭代实现，避免递归爆栈；邻接表用前向星数组存储，控制内存占用。

## 复杂度

时间 $O(26n)$，空间 $O(n)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

<<< ./solution.cj

</details>
