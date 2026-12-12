---
oj: dmy
pid: '612'
title: 圆桌座次
difficulty: 普及-
tags:
  - 贪心
timeLimit: 2s
memoryLimit: 512m
---

> 数据规模：$2 \le N \le 2 \times 10^5$，$1 \le A_i \le 10^9$。

## 思路

把友善值从大到小排序，记为 $b_1 \ge b_2 \ge \cdots \ge b_N$。

观察入座规则：除第一位（得 $0$ 分）外，每位新客人的得分是左右邻座友善值中较小的一个。

**上界**：第 $k$ 位入座的客人（$k \ge 2$）得分时，桌上只有 $k-1$ 个人，他的左右邻座都来自这 $k-1$ 个人。若他的得分超过 $b_{\lceil k/2 \rceil}$，那么两个邻座的友善值都必须严格大于 $b_{\lceil k/2 \rceil}$，即友善值前 $\lceil k/2 \rceil$ 名中至少要有两个不同的、比 $b_{\lceil k/2 \rceil}$ 大的人同时在场且相邻关系可用——但对每个 $k$，把所有客人的得分依次记为 $s_2, s_3, \ldots, s_N$，可以归纳证明 multiset $\{s_2, \ldots, s_k\}$ 逐项不超过 $b_1, b_2, b_2, b_3, b_3, \ldots$：每个新得分是两个在场者取 $\min$，而一个在场者至多「贡献」两次自己的友善值（它被新客人夹在中间两次之后，周围空隙的最小值就不会再超过它）。因此第 $k$ 位客人的得分至多为 $b_{\lceil k/2 \rceil}$。

**构造达到上界**：按 $b_1, b_2, \ldots, b_N$ 的顺序入座。$b_1$ 得 $0$ 分；$b_2$ 坐在 $b_1$ 两侧（只有一人时两端视为同一人），得 $b_1$ 分；之后保持圆桌上的人始终是 $b_1, \ldots, b_{k-1}$ 且相邻关系如 $b_1, b_3, b_5, \ldots, b_6, b_4, b_2$ 这样的「高低交错」排列，新客人 $b_k$ 总有一个空隙的两端都 $\ge b_{\lceil k/2 \rceil}$ 可坐，得分恰为 $b_{\lceil k/2 \rceil}$。

于是答案为：

$$\sum_{k=2}^{N} b_{\lceil k/2 \rceil} = b_1 + b_2 + b_2 + b_3 + b_3 + \cdots$$

## 复杂度

- 时间复杂度：$O(N \log N)$（排序）
- 空间复杂度：$O(N)$

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

```cangjie
import std.env.*
import std.convert.*
import std.sort.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    sort(a, descending: true)
    var ans: Int64 = 0
    for (k in 1..n) {
        ans += a[k / 2]
    }
    println(ans)
}
```

</details>
