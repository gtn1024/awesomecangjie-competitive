---
title: '水族箱加水'
---

> 对于 $100\%$ 的数据，$1\le t\le 10^4$，$1\le n\le 2\times 10^5$，$1\le x,a_i\le 10^9$，同一输入内 $\sum n\le 2\times 10^5$。

## 思路

把水位升到高度 $h$ 所需的水量为

$$
\text{cost}(h)=\sum_{i=1}^{n}\max(0,\ h-a_i)
$$

它是关于 $h$ 的单调不减函数，因此可以二分答案：找到最大的整数 $h$ 使得 $\text{cost}(h)\le x$。

快速计算 $\text{cost}(h)$：把 $a$ 排序并预处理前缀和。设 $cnt$ 为严格小于 $h$ 的柱子数（在有序数组中二分即得），则

$$
\text{cost}(h)=h\cdot cnt-\sum_{i\le cnt}a_i
$$

即只需对有序数组做一次二分查找加一次前缀和查询，$O(\log n)$ 完成判定。

答案下界是 $1$（因为 $a_i\ge 1$，$h=1$ 时不需要加水），上界取 $\max a_i+x$（全部水浇在同一列也不会超过这个高度）。

## 复杂度

每组数据排序 $O(n\log n)$，二分答案 $\log(\max a+x)$ 次，每次判定 $O(\log n)$。总复杂度 $O(n\log n)$，$\sum n\le 2\times 10^5$，轻松通过。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

<<< ./solution.cj

</details>
