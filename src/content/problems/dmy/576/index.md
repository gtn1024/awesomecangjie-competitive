---
oj: dmy
pid: '576'
title: '[R85B]黑板'
difficulty: 普及
tags:
  - 枚举
timeLimit: 1s
memoryLimit: 512m
---

> 对于 $100\%$ 的数据，$1 \le n \le 100$，$1 \le k_i \le 50$，$1 \le a_{i, j} \le 50$。

## 思路

设第 $i$ 块黑板上的编号集合为 $S_i$。选中第 $i$ 块黑板后，编号 $x$ 会从所有黑板上被擦去，当且仅当 $x \in S_i$。因此黑板 $j$ 被擦空，当且仅当 $S_j$ 中的每个编号都属于 $S_i$，即 $S_j \subseteq S_i$。

于是直接枚举选中的黑板 $i$，统计满足 $S_j \subseteq S_i$ 的黑板数量，取最大值即可。

由于编号不超过 $50$，可以把每个集合压成一个 $64$ 位整数掩码：编号 $x$ 对应第 $x-1$ 位。包含关系 $S_j \subseteq S_i$ 用位运算判断：$(\textit{mask}_j \mathbin{\&} \textit{mask}_i) = \textit{mask}_j$。

## 复杂度

时间复杂度 $O(n^2)$，空间复杂度 $O(n)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

```cangjie
import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let mask = Array<UInt64>(n, { _ => 0 })
    for (i in 0..n) {
        let parts = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        for (j in 1..parts.size) {
            mask[i] = mask[i] | (1 << (parts[j] - 1))
        }
    }
    var ans: Int64 = 0
    for (i in 0..n) {
        var cnt: Int64 = 0
        for (j in 0..n) {
            if ((mask[j] & mask[i]) == mask[j]) {
                cnt += 1
            }
        }
        if (cnt > ans) {
            ans = cnt
        }
    }
    println(ans)
}
```

</details>
