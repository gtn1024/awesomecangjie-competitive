---
title: '[R8E] 区间MEX'
---

> 数据规模：$1 \le n \le 2 \times 10^6$，$P$ 是 $0 \sim n$ 的排列。

## 思路

记 $pos[x]$ 为值 $x$ 在 $P$ 中的下标。把答案转成「至少」的形式更好算：令 $sum[i]$ 为 $\text{MEX}(L,R) \ge i$ 的区间数量，则 $\text{MEX}(L,R) = i$ 的区间数 $ans[i] = sum[i] - sum[i+1]$。

$\text{MEX}(L,R) \ge i$ 等价于 $0,1,\dots,i-1$ 全都落在 $[L,R]$ 内，即 $L \le \min\{pos[0..i-1]\}$ 且 $R \ge \max\{pos[0..i-1]\}$。维护前缀最小下标 $mn[i] = \min\{pos[0..i]\}$、前缀最大下标 $mx[i] = \max\{pos[0..i]\}$，则

$$sum[i] = mn[i-1] \cdot (len - mx[i-1] + 1), \quad i \ge 1$$

$sum[0]$ 等于区间总数 $\dfrac{len(len+1)}{2}$（$len = n+1$）。从 $i=0$ 起逐步递推 $sum[i]$ 与 $sum[i+1]$ 即得 $ans$。

复杂度：时间 $O(n)$，空间 $O(n)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

<<< ./solution.cj

</details>

要点：

- 「恰好等于」难数时改数「至少」，再用差分（$ans[i] = sum[i] - sum[i+1]$）还原，是这类计数题的常用套路。
- $\text{MEX} \ge i$ 要求 $0 \sim i-1$ 全在区间内，于是只剩前缀最值这一约束，直接 $O(n)$ 扫描。
