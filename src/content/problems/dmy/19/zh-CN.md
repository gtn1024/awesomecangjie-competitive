---
title: '[R4A] 数位交换'
---

## 思路

设百位、十位、个位分别为 $a$、$b$、$c$，即 $a = X / 100$，$b = (X - a \times 100) / 10$，$c = X \% 10$。

交换个位与百位后得到 $c \times 100 + b \times 10 + a$。由于是作为整数输出，前导 $0$ 会被自然省略（如 $650 \rightarrow 56$），因此不需要特殊处理。

复杂度：时间 $O(1)$，空间 $O(1)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

<<< ./solution.cj

</details>
