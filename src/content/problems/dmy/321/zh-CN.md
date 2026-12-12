---
title: '[R51G]组合数论'
---

> 数据规模：$1 \le n \le 10^5$。

## 思路

记固定 $i$ 时的和为 $F_i$。把 $j=0$ 这一项补入不会改变答案，有

$$
F_i=i\sum_{j=0}^{i}\frac{j}{\gcd(i,j)}\binom{i}{j}
$$

注意到

$$
\gcd(i,j)=\gcd(i,i-j),\qquad \binom{i}{j}=\binom{i}{i-j}
$$

因此把第 $j$ 项和第 $i-j$ 项配对，二者的下标之和为 $i$，可得

$$
F_i=\frac{i^2}{2}\sum_{j=0}^{i}\frac{1}{\gcd(i,j)}\binom{i}{j}
$$

定义数论函数 $h$ 满足

$$
\frac{1}{m}=\sum_{d\mid m}h(d)
$$

它可以通过约数容斥预处理：先令 $h(m)=m^{-1}$，再按从小到大的顺序，把已经求出的 $h(d)$ 从所有 $d$ 的更大倍数中减去。于是

$$
\begin{aligned}
F_i
&=\frac{i^2}{2}\sum_{j=0}^{i}\binom{i}{j}
  \sum_{d\mid i,\ d\mid j}h(d)\\
&=\frac{i^2}{2}\sum_{d\mid i}h(d)L(i,d),
\end{aligned}
$$

其中

$$
L(i,d)=\sum_{\substack{0\le j\le i\\d\mid j}}\binom{i}{j}
$$

把 $i$ 写成 $dt$。令

$$
A_d(x)=\sum_{k\ge 0}\frac{x^k}{(dk)!}
$$

则

$$
L(dt,d)=(dt)!\,[x^t]A_d(x)^2
$$

所以每个 $d$ 所需的全部 $L(dt,d)$，本质上是序列 $\frac{1}{(dk)!}$ 与自身的卷积。

直接对所有 $d$ 做完整 NTT 的常数较大，代码采用三段处理：

- 当 $d\le 16$ 时，维护 $dp_r=\sum_{j\equiv r\pmod d}\binom{s}{j}$。加入一个元素后的转移为 $dp'_r=dp_r+dp_{r-1}$；每经过 $d$ 次转移，当前 $dp_0$ 就是 $L(dt,d)$。
- 当 $d>16$ 且 $\lfloor n/d\rfloor\le 192$ 时，卷积很短，利用对称性直接计算每个系数。
- 其余情况使用 NTT 求序列的自卷积。

最后枚举 $d$ 和 $t$，把

$$
\frac{(dt)^2}{2}h(d)L(dt,d)
$$

累加到答案中。

## 复杂度

设小值阈值为 $D=16$，短卷积阈值为 $B=192$。时间复杂度为

$$
O(nD^2+nB+n\log^2 n)=O(n\log^2 n)
$$

空间复杂度为 $O(n)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

<<< ./solution.cj

</details>
