---
title: '[R38D]MINIMEX'
---

> $1 \leq n, q \leq 10^6$，$A$ 中元素两两不同，$0 \le A_i < n$，$1 \leq l < r \leq n$。

## 思路

题目要求每次询问计算 $\min(A_l, \dots, A_{r-1}) \cdot \mathrm{MEX}(A_l, \dots, A_r)$，即两个独立的子问题：区间最小值（左闭右开 $[l, r-1]$）与区间 MEX（闭区间 $[l, r]$）。

注意到 $A$ 中元素两两不同且 $0 \le A_i < n$，所以 $A$ 恰是 $\{0, 1, \dots, n-1\}$ 的一个排列，每个值出现且仅出现一次。

### 第一部分：区间最小 RMQ

用稀疏表（Sparse Table）$O(n \log n)$ 预处理、$O(1)$ 查询即可。值域 $< n$，用 `Int32` 存表项以控制内存。

### 第二部分：离线区间 MEX

由于 $A$ 是排列，值 $v$ 的位置 $\mathrm{pos}[v]$ 是唯一确定的。$v \in [l, r]$ 出现当且仅当 $l \le \mathrm{pos}[v] \le r$，所以：

$$\mathrm{MEX}(l, r) = \min \{\, v \ge 0 \mid \mathrm{pos}[v] < l \text{ 或 } \mathrm{pos}[v] > r \,\}$$

把所有询问**按右端点 $r$ 升序排序**后离线处理。维护一棵关于值域 $v \in [0, n-1]$ 的线段树，其叶子存 $\mathrm{last}[v]$：当 $\mathrm{pos}[v] \le r$（值已在 $\le r$ 处出现）时 $\mathrm{last}[v] = \mathrm{pos}[v]$，否则（尚未激活）$\mathrm{last}[v] = 0$。

随 $r$ 从小到大推进时，依次激活 $A[r]$ 对应的值（把 $\mathrm{last}[v]$ 设为 $r$）。对询问 $(l, r)$：

- $\mathrm{last}[v] < l$ 涵盖了两类值：尚未激活的（$\mathrm{pos}[v] > r$，即 $\mathrm{last}=0 < l$）与已激活但 $\mathrm{pos}[v] < l$ 的。这两类都表示 $v$ 不在 $A[l, r]$ 中。
- 已激活且 $l \le \mathrm{pos}[v] \le r$ 的值，$\mathrm{last}[v] \ge l$，表示 $v$ 出现了。

于是 $\mathrm{MEX}(l, r)$ 就是满足 $\mathrm{last}[v] < l$ 的最小 $v$。线段树维护区间最小值，从根开始**单条路径下降**：若左子树最小值 $< l$ 就走左子树，否则走右子树，$O(\log n)$ 找到答案。

边界：若所有真实值 $\mathrm{last}[v] \ge l$（区间 $[l, r]$ 包含了 $\{0, \dots, n-1\}$ 的一个排列前缀），则 $\mathrm{MEX} = n$。实现时把线段树填充到 $2$ 的幂，超出 $n$ 的填充叶子置为 $n+1$（大于任何 $l$），既不参与最小值比较，也保证下降不会落到非法位置。

### 复杂度

- 稀疏表预处理 $O(n \log n)$，查询 $O(1)$。
- 线段树：$n$ 次激活 + $q$ 次查询，各 $O(\log n)$。

总计 $O((n + q) \log n)$，$n, q = 10^6$、$\log n \approx 20$ 时约 $4 \times 10^7$ 次操作，配合迭代式线段树，算出答案后直接用 `println` 输出，在 $3\text{s}$ 时限内可过（实测最大点约 $1.3\text{s}$，内存约 $265\text{MB}$）。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

<<< ./solution.cj

</details>
