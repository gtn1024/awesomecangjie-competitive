---
oj: dmy
pid: "593"
title: 木料怎么切
difficulty: 普及
tags:
  - 二分
timeLimit: 2s
memoryLimit: 512MB
---

## 数据规模

$1 \le N \le 2 \times 10^5$，$0 \le K \le 10^9$，$1 \le A_i \le 10^9$。

## 思路

设最终允许的最长木段长度为 $x$。对于一根长 $A_i$ 的木料，要让它切出的每段都不超过 $x$，最优做法是切成 $\lceil A_i / x \rceil$ 段等长的木段，需要切 $\lceil A_i / x \rceil - 1$ 刀，且不可能用更少的刀数做到（$t$ 刀至多切出 $t + 1$ 段，$t + 1$ 段总长 $A_i$，必有一段不小于 $A_i / (t+1)$）。因此总刀数需求为

$$
\sum_{i=1}^{N} \left( \left\lceil \frac{A_i}{x} \right\rceil - 1 \right)
$$

这个值随 $x$ 单调不增，于是可以二分答案。

由于题目要求输出最小长度向上取整后的结果，而「真实最优值不超过整数 $m$」等价于「用 $m$ 作为上限可行」，所以直接**二分最小的可行整数** $m$，判定条件为上述总和不超过 $K$，最后输出即为所求，无需处理浮点数。

注意 $K$ 可达 $10^9$，累加刀数时一旦超过 $K$ 即可提前退出，既防溢出也加速判定。

## 复杂度

判定 $O(N)$，二分范围 $[1, \max A_i]$，总复杂度 $O(N \log(\max A_i))$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

```cangjie
import std.env.*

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

var a = Array<Int64>(0, { _ => 0 })
var n: Int64 = 0
var k: Int64 = 0

func check(m: Int64): Bool {
    var cuts: Int64 = 0
    for (i in 0..n) {
        cuts += (a[i] + m - 1) / m - 1
        if (cuts > k) { return false }
    }
    return true
}

main() {
    gdata = getStdIn().readToEnd().getOrThrow().toArray()
    n = nextInt()
    k = nextInt()
    a = Array<Int64>(n, { _ => nextInt() })
    var lo: Int64 = 1
    var hi: Int64 = 1
    for (i in 0..n) {
        if (a[i] > hi) { hi = a[i] }
    }
    while (lo < hi) {
        let mid = (lo + hi) / 2
        if (check(mid)) {
            hi = mid
        } else {
            lo = mid + 1
        }
    }
    println(lo)
}
```

</details>
