---
title: '[R5E] 余数和'
---

## 思路

$$N \bmod i = N - i \times \left\lfloor \frac{N}{i} \right\rfloor$$

所以 $\sum_{i=1}^{N}(N \bmod i) = N^2 - \sum_{i=1}^{N} i \times \left\lfloor \frac{N}{i} \right\rfloor$。

$\left\lfloor \frac{N}{i} \right\rfloor$ 只有 $O(\sqrt N)$ 种取值，按相同的商分块：对块 $[l, r]$（$r = \left\lfloor \frac{N}{\lfloor N/l \rfloor} \right\rfloor$），商为 $q$，贡献为 $q \times \frac{(l+r)(r-l+1)}{2}$。

复杂度：时间 $O(\sqrt N)$，空间 $O(1)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

<<< ./solution.cj

</details>
