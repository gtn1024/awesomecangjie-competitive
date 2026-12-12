---
title: '[R37C]云朵'
---

> $2 \le n \le 2 \times 10^5$，$1 \le a_i \le 10^9$。

## 思路

操作「选 $x$，给前 $x$ 根各加 $x$」本质上把数组分成两段：前缀 $a_1, \dots, a_x$ 整体 $+x$，后缀 $a_{x+1}, \dots, a_n$ 保持不变。也可以选择 **不操作**（相当于 $x=0$）。

固定一个前缀长度 $x$ 后，操作完的整段数组的最大值与最小值只能来自两个部分：

- 前缀：前缀里每个元素都加上同一个 $x$，所以 **前缀最大值 $= (\max_{i \le x} a_i) + x$**，前缀最小值 $= (\min_{i \le x} a_i) + x$；
- 后缀：后缀元素不变，后缀最大值 $= \max_{i > x} a_i$，后缀最小值 $= \min_{i > x} a_i$。

因此整段的

$$
\text{max} = \max\bigl(\max_{i \le x} a_i + x,\; \max_{i > x} a_i\bigr),\quad
\text{min} = \min\bigl(\min_{i \le x} a_i + x,\; \min_{i > x} a_i\bigr).
$$

预处理四个数组：

- 前缀最大 / 最小 $\text{preMax}[x], \text{preMin}[x]$，对应 $a_1, \dots, a_x$；
- 后缀最大 / 最小 $\text{sufMax}[x], \text{sufMin}[x]$，对应 $a_x, \dots, a_n$（$x=n+1$ 时后缀为空，记为 $\pm\infty$）。

然后枚举 $x \in \{0, 1, \dots, n\}$（$x=0$ 即不操作，答案就是原数组的最大值减最小值），对每个 $x$ 用上式 $O(1)$ 算出 $\text{max}-\text{min}$，取最小值即可。

## 复杂度

时间 $O(n)$（一次预处理加一次枚举），空间 $O(n)$。$n \le 2 \times 10^5$ 足够通过。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

<<< ./solution.cj

</details>
