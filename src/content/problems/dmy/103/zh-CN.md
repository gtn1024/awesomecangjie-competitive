---
title: '[R18A]挑食'
---

> 数据规模：$1 \le n \le 10^5$，$1 \le x, a_i, b_i \le 1000$，$a_i \ne b_i$。

## 思路

一道菜只要使用了食材 $x$，`apiadu` 就不喜欢它。逐道菜读取 $(a_i, b_i)$，若 $a_i = x$ 或 $b_i = x$ 就把计数器加一，最后输出计数器即可。

## 复杂度

时间 $O(n)$，空间 $O(1)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

<<< ./solution.cj

</details>
