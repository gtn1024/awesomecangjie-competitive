---
title: '两张倍数表'
---

## 数据规模

对于 $100\%$ 的数据，$1\le N,M\le10^8$ 且 $N\ne M$，$1\le K\le10^{10}$。

## 思路

直接模拟两张表显然不可行，考虑**二分答案**。

设 $f(x)$ 表示不超过 $x$ 的正整数中，恰好在一张表上出现的数的个数。$N$ 的倍数有 $\lfloor x/N\rfloor$ 个，$M$ 的倍数有 $\lfloor x/M\rfloor$ 个，而 $\operatorname{lcm}(N,M)$ 的倍数在两张表上都出现，要各减去一次，即减去 $2\lfloor x/\operatorname{lcm}(N,M)\rfloor$：

$$f(x)=\left\lfloor\frac{x}{N}\right\rfloor+\left\lfloor\frac{x}{M}\right\rfloor-2\left\lfloor\frac{x}{\operatorname{lcm}(N,M)}\right\rfloor$$

$f(x)$ 关于 $x$ 单调不降，因此二分找最小的 $x$ 使得 $f(x)\ge K$，这个 $x$ 一定在恰好一张表上，就是答案。

上界可以取 $K\cdot\max(N,M)$：设 $m=\max(N,M)$，$g=\gcd(N,M)$，因为 $N\ne M$ 且 $g\mid m$，所以 $m\ge 2g$，于是

$$f(Km)=K\left(1+\frac{m-2g}{n}\right)\ge K$$

其中 $n=\min(N,M)$。答案最大约 $10^{18}$，用 `Int64` 即可；注意 $\operatorname{lcm}$ 用 `n / g * m` 的顺序计算避免中间溢出。

## 复杂度

时间复杂度 $O(\log(K\cdot\max(N,M)))$，空间复杂度 $O(1)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

<<< ./solution.cj

</details>
