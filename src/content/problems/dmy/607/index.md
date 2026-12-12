---
oj: dmy
pid: '607'
title: 赶工清单
difficulty: 普及
tags:
  - 贪心
timeLimit: 2s
memoryLimit: 512m
---

## 数据规模

$1 \le N \le 2 \times 10^5$，$1 \le A_i, B_i \le 10^9$。

## 思路

经典调度问题：每项工作有处理时长 $A_i$ 和截止时刻 $B_i$，求是否存在一种顺序使所有工作都按时完成。

贪心策略是 **按截止时刻 $B_i$ 从小到大排序**，依次安排工作，模拟累计完成时刻 $t$：

- 每安排一项工作，令 $t \gets t + A_i$；
- 若某个时刻 $t > B_i$（该项工作超时），则不存在合法方案。

正确性可以用交换论证说明：假设存在合法方案，而其中有相邻两项 $i, j$ 满足 $B_i > B_j$ 却先做了 $i$。交换这两项后：

- $j$ 的完成时刻只会提前，必然不超时；
- $i$ 的完成时刻与交换前 $j$ 的完成时刻相同（都是两项时长之和），而交换前 $j$ 能按时完成，且 $B_i > B_j$，所以 $i$ 也不会超时。

因此任何合法方案都可以不断交换调整成按截止时间升序的方案，即「按 $B$ 升序做」只要能通过检验就必有解，通不过则无解。

## 复杂度

排序 $O(N \log N)$，模拟检验 $O(N)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

```cangjie
import std.env.*
import std.sort.*

var gdata = Array<Byte>(0, { _ => 0 })
var gpos: Int64 = 0

func nextInt(): Int64 {
    while (gpos < gdata.size && Int64(gdata[gpos]) <= 32) { gpos += 1 }
    var x: Int64 = 0
    while (gpos < gdata.size && Int64(gdata[gpos]) > 32) {
        x = x * 10 + Int64(gdata[gpos]) - 48
        gpos += 1
    }
    return x
}

main() {
    gdata = getStdIn().readToEnd().getOrThrow().toArray()
    let n = nextInt()
    let a = Array<Int64>(n, { _ => 0 })
    let b = Array<Int64>(n, { _ => 0 })
    for (i in 0..n) {
        a[i] = nextInt()
        b[i] = nextInt()
    }
    let idx = Array<Int64>(n, { i => i })
    sort(idx, by: { x: Int64, y: Int64 =>
        if (b[x] < b[y]) {
            Ordering.LT
        } else if (b[x] > b[y]) {
            Ordering.GT
        } else {
            Ordering.EQ
        }
    })
    var t: Int64 = 0
    var ok = true
    for (i in 0..n) {
        let k = idx[i]
        t += a[k]
        if (t > b[k]) {
            ok = false
        }
    }
    println(if (ok) { "Yes" } else { "No" })
}
```

</details>
