---
title: '[R7A] K的倍数'
---

> 数据规模：$1 \le L \le R \le 10^6$，$1 \le K \le 10^6$。

## 思路

$[L, R]$ 中 $K$ 的倍数个数为 $\lfloor R / K \rfloor - \lfloor (L - 1) / K \rfloor$，即前缀 $[1, x]$ 内 $K$ 的倍数个数之差，直接 $O(1)$ 计算。

复杂度：时间 $O(1)$，空间 $O(1)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

<<< ./solution.cj

</details>
