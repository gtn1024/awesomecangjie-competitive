---
title: '[R37G]烹饪大赛'
---

> 数据规模：$n \le 2 \times 10^5$，$a_i \le 10^6$，$x < 998244353$。

## 思路

设选出的集合 $S$ 大小为 $m$，其美味程度为 $x^m \times \gcd(S)$。我们需要对所有非空集合求和。

按 $\gcd$ 分组。记 $c_t$ 为能被 $t$ 整除的食材个数，则所有元素都被 $t$ 整除的非空集合有 $2^{c_t}-1$ 个，其中每个集合的贡献为 $x^{|S|}$，于是

$$F(t) = \sum_{\substack{S \ne \emptyset \\ t \mid \gcd(S)}} x^{|S|} = (1+x)^{c_t} - 1$$

而 $F(t)$ 又可以按 $\gcd$ 恰好等于 $t$ 的倍数拆分：$F(t) = \sum_{t \mid d} G(d)$，其中 $G(d)$ 是 $\gcd$ 恰好为 $d$ 的集合对 $x^{|S|}$ 之和。由莫比乌斯反演，答案

$$\text{ans} = \sum_{d} d \cdot G(d) = \sum_{t} F(t) \sum_{d \mid t} d \cdot \mu\!\left(\frac{t}{d}\right) = \sum_{t} \varphi(t) \cdot \big((1+x)^{c_t} - 1\big)$$

最后一步用到了 $\sum_{d \mid t} d \cdot \mu(t/d) = \varphi(t)$。

于是流程为：线性筛预处理 $1 \dots M$（$M = \max a_i$）的欧拉函数 $\varphi$；预处理 $(1+x)^k$（$k \le n$）；对每个 $t$ 用倍数枚举统计 $c_t = \sum_{t \mid v} \text{cnt}[v]$，累加 $\varphi(t) \cdot ((1+x)^{c_t} - 1)$ 即可。

## 复杂度

时间 $O(M \log M + n)$（倍数枚举总和为调和级数 $M \ln M$，$M \le 10^6$），空间 $O(M)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

<<< ./solution.cj

</details>
