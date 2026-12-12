---
title: '[R57C] RhythmName'
---

> 数据规模：$1 \le n, q \le 2 \times 10^5$，$0 \le t_i, l_i, r_i \le 10^4$，$l_i \le r_i$。

## 思路

成绩 $t_i$ 的值域只有 $0..10^4$，共 $10001$ 个取值，所以可以按值统计频次 $cnt_v$，再对每个查询 $[l, r]$ 计算

$$
\sum_{v = l}^{r} cnt_v \cdot (v - l)^2
$$

直接枚举 $v$ 是 $O(V)$ 每次，会超时。把平方展开：

$$
(v - l)^2 = v^2 - 2lv + l^2
$$

于是

$$
\sum_{v=l}^{r} cnt_v (v-l)^2 = \sum cnt_v v^2 - 2l \sum cnt_v v + l^2 \sum cnt_v
$$

预处理三个前缀和数组，下标 $i$ 表示值落在 $[0, i-1]$ 内的累计：

- $C(i) = \sum_{v < i} cnt_v$；
- $S(i) = \sum_{v < i} cnt_v \cdot v$；
- $Q(i) = \sum_{v < i} cnt_v \cdot v^2$。

区间 $[l, r]$ 内的频次、和、平方和分别用 $pre[r+1] - pre[l]$ 得到，代入公式即得答案；区间内无成绩时输出 $0$。

数值上界：$Q$ 最大约 $2 \times 10^5 \times 10^8 = 2 \times 10^{13}$，$l^2 \cdot C$ 最大约 $10^8 \times 2 \times 10^5 = 2 \times 10^{13}$，都在 Int64 范围内。

复杂度：时间 $O(n + q + V)$，空间 $O(V)$，其中 $V = 10^4$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

<<< ./solution.cj

</details>
