---
oj: dmy
pid: '596'
title: 数轴跳格子
difficulty: 普及
tags:
  - 二分
timeLimit: 1s
memoryLimit: 512m
---

## 数据规模

对于 $100\%$ 的数据，$1\le t\le10^4$，$1\le n\le2\times10^5$，$0\le l_i\le r_i\le10^9$，同一输入内 $\sum n\le2\times10^5$。

## 思路

二分答案。单步距离上限 $k$ 显然具有单调性：$k$ 可行则任意更大的 $k$ 也可行，因此可以二分最小的可行 $k$，范围 $[0,10^9]$。

判定给定 $k$ 是否可行：维护第 $i$ 步结束后可能站立的位置区间 $[lo,hi]$，初始 $[0,0]$。每来一步，位置区间先向两侧各扩张 $k$（单步最多移动 $k$），再与第 $i$ 个落脚区取交：

$$lo \leftarrow \max(l_i,\ lo - k),\qquad hi \leftarrow \min(r_i,\ hi + k).$$

若某一步后 $lo > hi$，说明 $k$ 不可行；否则全部走完即可行。

## 复杂度

每组数据 $O(n\log 10^9)$，总计 $O(\sum n\log 10^9)$。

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

var ls = Array<Int64>(0, { _ => 0 })
var rs = Array<Int64>(0, { _ => 0 })
var n: Int64 = 0

func check(k: Int64): Bool {
    var lo: Int64 = 0
    var hi: Int64 = 0
    for (i in 0..n) {
        lo = max(ls[i], lo - k)
        hi = min(rs[i], hi + k)
        if (lo > hi) {
            return false
        }
    }
    return true
}

main() {
    gdata = getStdIn().readToEnd().getOrThrow().toArray()
    let t = nextInt()
    for (_ in 0..t) {
        n = nextInt()
        ls = Array<Int64>(n, { _ => 0 })
        rs = Array<Int64>(n, { _ => 0 })
        for (i in 0..n) {
            ls[i] = nextInt()
            rs[i] = nextInt()
        }
        var l: Int64 = 0
        var r: Int64 = 1000000000
        while (l < r) {
            let mid = (l + r) / 2
            if (check(mid)) {
                r = mid
            } else {
                l = mid + 1
            }
        }
        println(l)
    }
}
```

</details>
