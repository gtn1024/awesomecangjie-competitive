---
title: '[R7C] 二维gcd和'
---

> 数据规模：$1 \le N, M \le 2 \times 10^6$。

## 思路

把 $\gcd(i, N)$ 作为公因式提出，原式可化为两个独立的一维和之积：

$$
\sum_{i=1}^N\sum_{j=1}^M \gcd(i,N)\cdot\gcd(j,M)
= \left(\sum_{i=1}^N \gcd(i,N)\right)\left(\sum_{j=1}^M \gcd(j,M)\right)
$$

记 $f(x) = \sum_{i=1}^x \gcd(i, x)$。按最大公因数分组：$\gcd(i, x) = d$ 当且仅当 $d \mid x$ 且 $\gcd(i/d, x/d) = 1$，这样的 $i$ 恰有 $\varphi(x/d)$ 个，所以

$$f(x) = \sum_{d \mid x} d \cdot \varphi(x / d)$$

用欧拉筛预处理 $\varphi(1 \sim \max(N,M))$，再枚举 $x$ 的因子 $d$（只枚举到 $\sqrt x$，因子成对出现）即可 $O(\sqrt x)$ 求出 $f(x)$。最后把 $f(N)$ 与 $f(M)$ 相乘并对 $998244353$ 取模。

复杂度：时间 $O(\max(N,M) + \sqrt N + \sqrt M)$，空间 $O(\max(N,M))$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

<<< ./solution.cj

</details>
