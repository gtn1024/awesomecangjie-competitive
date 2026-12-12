---
title: '[R62F] 因数'
---

> 数据规模：$1 \le a, b \le 10^5$，$1 \le n \le 10^{14}$。

## 思路

$f_n$ 始终是 $a!$ 与 $b!$ 的乘积，因此可以写成

$$
f_n = (a!)^{x_n} \cdot (b!)^{y_n}
$$

由递推式 $f_n = f_{n-1} \cdot f_{n-2}$ 可知指数 $x_n$、$y_n$ 满足同样的斐波那契式递推：

$$
x_n = x_{n-1} + x_{n-2}, \quad y_n = y_{n-1} + y_{n-2}
$$

初始值为 $(x_1, x_2) = (1, 0)$、$(y_1, y_2) = (0, 1)$。由于 $n$ 高达 $10^{14}$，用**矩阵快速幂**在 $O(\log n)$ 时间内求出 $x_n$、$y_n$（转移矩阵为 $\begin{bmatrix}0 & 1 \\ 1 & 1\end{bmatrix}$）。

接下来求 $f_n$ 的因子个数。将 $f_n$ 分解质因数 $f_n = \prod_p p^{c_p}$，则正因子个数为

$$
d(f_n) = \prod_p (c_p + 1)
$$

质数 $p$ 在 $m!$ 中的指数由勒让德公式给出：

$$
v_p(m!) = \sum_{k \ge 1} \left\lfloor \frac{m}{p^k} \right\rfloor
$$

于是先筛出 $\max(a, b)$ 范围内的所有质数，对每个质数 $p$ 计算 $v_p(a!)$ 与 $v_p(b!)$，得到

$$
d(f_n) = \prod_p \left( v_p(a!) \cdot x_n + v_p(b!) \cdot y_n + 1 \right) \bmod 998244353
$$

$x_n$、$y_n$ 在矩阵快速幂中直接对 $998244353$ 取模，由模运算的分配律，最终答案不变。

## 复杂度

筛法 $O(N \log \log N)$（$N = \max(a, b) \le 10^5$），矩阵快速幂 $O(\log n)$，对每个质数累加指数共 $O(\pi(N) \log N)$ 次除法，总复杂度 $O(N \log \log N + \log n)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

<<< ./solution.cj

</details>
