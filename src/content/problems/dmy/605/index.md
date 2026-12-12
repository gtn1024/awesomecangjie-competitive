---
oj: dmy
pid: '605'
title: 争取选票
difficulty: 普及
tags:
  - 贪心
  - 排序
timeLimit: 2s
memoryLimit: 512m
---

> 对于 $100\%$ 的数据，$1\le N\le 2\times 10^5$，$1\le A_i,B_i\le 10^9$。

## 思路

设青木的初始总票数为 $S = \sum A_i$。蜗蜗不去任何城镇时，票数为 $0$ 比 $S$，落后 $S$ 票。

若蜗蜗去第 $i$ 个城镇演讲，该城镇的 $A_i$ 名青木支持者和 $B_i$ 名弃权者都会投给蜗蜗：蜗蜗得到 $A_i+B_i$ 票，同时青木失去 $A_i$ 票。因此双方票数差（蜗蜗 − 青木）净增加

$$
(A_i + B_i) + A_i = 2A_i + B_i
$$

于是问题等价于：从 $N$ 个数 $2A_i+B_i$ 中选出最少数量的数，使其总和**严格大于** $S$。

显然，要使得选的个数最少，每次都选当前收益最大的那个，即把所有 $2A_i+B_i$ 从大到小排序，依次累加，直到总和超过 $S$ 为止。因为每个数的收益相互独立，先选收益大的不会使后续选择变劣，贪心正确。

注意总和最大可达 $3\times 10^{14}$ 级别，需要用 64 位整数。

## 复杂度

排序为主，时间复杂度 $O(N\log N)$，空间复杂度 $O(N)$。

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
    var total: Int64 = 0
    let gain = Array<Int64>(Int64(n), { _ => 0 })
    for (i in 0..n) {
        let parts = reader.readln().getOrThrow().split(" ", removeEmpty: true)
        let a = Int64.parse(parts[0])
        let b = Int64.parse(parts[1])
        total += a
        gain[i] = 2 * a + b
    }
    sort(gain, descending: true)
    var diff: Int64 = 0
    var ans: Int64 = 0
    for (i in 0..n) {
        if (diff > total) {
            break
        }
        diff += gain[i]
        ans += 1
    }
    println(ans)
}
```

</details>
