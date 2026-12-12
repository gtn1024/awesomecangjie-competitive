---
title: '[R8C] 点名'
---

> 数据规模：$1 \le n, m \le 10^5$，$1 \le |S_i| \le 10$。

## 思路

一次点名只跟「名字首字母」或「名字末尾字母」有关。统计 $pre[c]$ 为点名首字母为 $c$ 的次数，$suf[c]$ 为点名末尾字母为 $c$ 的次数，则第 $i$ 个同学被点到的次数为 $pre[\text{首字母}] + suf[\text{末尾字母}]$。

字符 $c$ 用 `UInt32(c) - UInt32(r'a')` 转成 $0 \sim 25$ 的下标。

复杂度：时间 $O(n + m)$，空间 $O(26)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

<<< ./solution.cj

</details>
