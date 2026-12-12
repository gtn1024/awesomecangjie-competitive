---
title: '[R20E]数对谜题'
---

## 题目

给定两个正整数 $X$ 和 $Y$，找出所有满足以下条件的有序正整数对 $(A, B)$：

- $A - B = X$；
- $\dfrac{\mathrm{lcm}(A, B)}{\gcd(A, B)} = Y$。

若有多个解，按 $A$ 的大小升序输出。多组测试数据。

> 对于 $100\%$ 的数据，$1 \le T \le 10$，$1 \le X \le 10^9$，$1 \le Y \le 10^{12}$，且 $Y \times X^2 \le 10^{18}$。

## 思路

设 $g = \gcd(A, B)$，$A = g \cdot a$，$B = g \cdot b$，则 $\gcd(a, b) = 1$。代入两个条件：

$$
A - B = g(a - b) = X,
$$

$$
\frac{\mathrm{lcm}(A, B)}{\gcd(A, B)} = \frac{A \cdot B / g}{g} = a \cdot b = Y.
$$

记 $d = a - b$，则 $d$ 必为 $X$ 的因子，且 $g = X / d$。又由 $a - b = d$、$a \cdot b = Y$ 可得

$$
(a + b)^2 = (a - b)^2 + 4ab = d^2 + 4Y,
$$

即 $a + b = \sqrt{d^2 + 4Y}$。

**因此只需枚举 $X$ 的所有因子 $d$**，判断 $d^2 + 4Y$ 是否为完全平方数 $s^2$；若是，则 $a = (s + d) / 2$，$b = (s - d) / 2$，得到一组解 $A = (X / d) \cdot a$，$B = (X / d) \cdot b$。

注意两点：

- 必须额外校验 $\gcd(a, b) = 1$。若 $\gcd(a, b) = c > 1$，则实际有 $\gcd(A, B) = g \cdot c$，此时 $\mathrm{lcm}(A,B) / \gcd(A,B) = a \cdot b / c^2 \ne Y$，不满足条件；
- 每个解唯一对应一个因子 $d$（因为 $(A, B)$ 唯一确定 $g$ 与 $(a, b)$），所以枚举过程不会产生重复解。

$X \le 10^9$，试除到 $\sqrt{X} \le 31623$ 即可枚举全部因子；$d^2 + 4Y \le 10^{18} + 4 \times 10^{12}$，平方根在 `Int64` 范围内，完全平方判断可先取浮点平方根再向两侧微调修正（微调次数为常数，结果精确）。

## 复杂度

- 时间复杂度：$O(\sqrt{X})$，每组数据试除 $\sqrt{X} \le 31623$ 次，$T \le 10$ 完全够快。
- 空间复杂度：$O(K)$，$K$ 为解的个数，用于收集并排序输出。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

<<< ./solution.cj

</details>
