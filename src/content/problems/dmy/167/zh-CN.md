---
title: '[R27G] 山峰'
---

> 数据规模：$n \le 300$（$n$ 为奇数），$H \le 700$，$X_i \le 500$。

## 思路

$n$ 为奇数，设 $m = (n-1)/2$。偶数位置是「山峰」，奇数位置是「山谷」。记山谷为 $v_1, \ldots, v_{m+1}$（$v_j = h_{2j-1}$），山峰为 $p_1, \ldots, p_m$（$p_j = h_{2j}$），则约束变为：

$$p_j \ge v_j + v_{j+1},\qquad p_j \le X_{2j}$$

令 $p_j = v_j + v_{j+1} + q_j$，其中 $0 \le q_j \le X_{2j} - v_j - v_{j+1}$（不满足时方案数为 $0$）。

做 DP：状态 $(a, s)$ 表示当前山谷值 $a = v_j$、累计和 $s$（截断到 $H$，下标 $H$ 表示和 $\ge H$）。转移时枚举下一个山谷 $b = v_{j+1}$ 和增量 $q$：

$$(a, s) \to \left(b,\ \min\left(H,\ s + a + 2b + q\right)\right),\qquad 0 \le q \le T - a - b$$

其中 $T = X_{2j}$ 是当前山峰的上界。

直接做是 $O(m \cdot X^2 \cdot H)$，需要优化转移。记 $f_a(s)$ 为当前状态数、$F_a(s) = \sum_{t \le s} f_a(t)$ 为其前缀和。固定 $b$ 与目标和 $t$，能转移到 $t$ 的条件是 $s + a + 2b \le t \le s + b + T$，即 $s \in [t - b - T,\ t - a - 2b]$。因此：

$$\text{newdp}_b[t] = \sum_{a \le T-b} \bigl(F_a(t - a - 2b) - F_a(t - b - T - 1)\bigr)$$

第一项是「对角线前缀和」$\sum_{a \le y} F_a(d - a)$（$d = t - 2b$，$y = T - b$），第二项是 $\sum_{a \le y} F_a(s_0)$（$s_0 = t - b - T - 1$），两者都可以对每个 $d$/$s_0$ 沿 $a$ 做一次前缀和得到，从而每个状态 $O(1)$ 求出。下标 $t = H$ 的值用「总方案数减去 $t < H$ 的部分」补齐：

$$\text{newdp}_b[H] = \sum_{a \le T-b} (T - a - b + 1) \cdot \text{rowsum}(a) - \sum_{t < H} \text{newdp}_b[t]$$

初始状态 $v_1 = a$：$\text{dp}[a][\min(a, H)] = 1$。处理完全部 $m$ 个山峰后，答案为 $\sum_b \text{dp}[b][H]$。中间值不超过 $10^{18}$，可直接用 `Int64` 累计，仅在对结果取模处做模运算。

## 复杂度

时间 $O(m \cdot X \cdot H) \approx 1.5 \times 10^8$，空间 $O(X \cdot H)$，其中 $X = 500$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

<<< ./solution.cj

</details>
