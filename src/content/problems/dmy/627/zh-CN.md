---
title: '树上的约数'
---

> 对于 $100\%$ 的数据，满足 $1\le n\le 2\times 10^5$，$1\le M\le 10^9$。

## 思路

关键观察：**约束按质因数独立**。把 $M$ 分解为 $\prod p^{e_p}$，则每个 $x_v$ 对应每个质数 $p$ 的一个指数 $a_v\in[0,e_p]$，而

$$\gcd(x_u,x_v)=c \iff \forall p,\ \min(a_u,a_v)=v_p(c),\qquad \operatorname{lcm}(x_u,x_v)=c \iff \forall p,\ \max(a_u,a_v)=v_p(c).$$

每个质数的指数选择互不影响，因此答案等于**各质数对应的树上方案数的乘积**。

若某条边的 $c\nmid M$（含某质数指数超过 $M$ 中的指数、或含 $M$ 没有的质因子），则答案为 $0$。

对每个质数 $p$（设 $e=v_p(M)$）单独做一次树形 DP。以 $1$ 为根，$\mathrm{dp}_v(a)$ 表示 $v$ 的子树全部合法、且 $a_v=a$ 的方案数。合并子树 $u$ 时，设该边对质数 $p$ 的目标指数为 $\alpha$：

- $t=1$（$\min(a,b)=\alpha$）：$a<\alpha$ 时不可行；$a=\alpha$ 时 $b$ 可以取 $[\alpha,e]$ 中任意值（后缀和）；$a>\alpha$ 时必须有 $b=\alpha$。
- $t=2$（$\max(a,b)=\alpha$）：$a>\alpha$ 时不可行；$a=\alpha$ 时 $b$ 可以取 $[0,\alpha]$ 中任意值（前缀和）；$a<\alpha$ 时必须有 $b=\alpha$。

## 复杂度

每条边的转移 $O(e)$，一个质数的 DP 为 $O(n\cdot e)$。由于 $M\le 10^9$，有 $\sum_p e_p\le \log_2 M<30$，总复杂度 $O\!\left(n\sum e_p\right)\le 2\times 10^5\times 30$，非常宽裕。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

<<< ./solution.cj

</details>
