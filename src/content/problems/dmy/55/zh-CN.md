---
title: '[R10A] 比大小'
---

> 数据规模：$1 \le a, b, c, d \le 1000$。

## 思路

$b$、$d$ 均为正数，两边同乘 $b \times d$ 不改变大小关系，因此只需比较 $a \times d$ 与 $b \times c$。

复杂度：时间 $O(1)$，空间 $O(1)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

<<< ./solution.cj

</details>
