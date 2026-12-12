---
title: '[R56B] 复读机'
---

> 数据规模：$1 \le n, k \le 50$，$s$ 只由小写字母组成。

## 思路

直接模拟：依次取出 $s$ 的每个字符，各重复输出 $k$ 次即可。输出串总长度为 $n \times k \le 2500$，直接逐字符 `print` 输出，行尾 `println()` 补换行。

复杂度：时间 $O(nk)$，空间 $O(nk)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

<<< ./solution.cj

</details>
