---
title: '[R64A] 10'
---

> 数据规模：$1 \le n \le 100$。

## 思路

$10^n$ 是 1 后面跟 $n$ 个 0，共 $n+1$ 位，超出了 `Int64` 的表示范围，直接用字符串输出。

复杂度：时间 $O(n)$，空间 $O(n)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

<<< ./solution.cj

</details>

要点：

- 直接用 println 逐个输出 `n + 1` 个字符即可，不需要任何数值运算。
