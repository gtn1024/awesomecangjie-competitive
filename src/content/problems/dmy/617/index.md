---
oj: dmy
pid: '617'
title: 羊羹怎么切
difficulty: 普及
tags:
  - 二分
timeLimit: 2s
memoryLimit: 512m
---

## 数据规模

$1\le K\le N\le 10^5$，$0<A_1<A_2<\cdots<A_N<L\le 10^9$。

## 思路

经典的「最大化最小值」二分答案。

**判定**：给定候选长度 $x$，判断是否能让每段都不短于 $x$。从左往右贪心：维护上一个切点 $\textit{prev}$（初始为 $0$），遇到第一个满足 $A_i-\textit{prev}\ge x$ 的标记就切一刀并更新 $\textit{prev}$，最多切 $K$ 刀。贪心「能早切就早切」让前面各段尽量贴近 $x$，从而给最后一段留下最长的余量；因此只要这样切满 $K$ 刀且最后一段 $L-\textit{prev}\ge x$，$x$ 就可行，否则不可行。

可行性关于 $x$ 单调（$x$ 越小越容易满足），于是在 $[1,L]$ 上二分最大的可行 $x$ 即可。

## 复杂度

每次判定 $O(N)$，二分 $\log L$ 次，总复杂度 $O(N\log L)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

```cangjie
import std.env.*
import std.convert.*

var n: Int64 = 0
var l: Int64 = 0
var k: Int64 = 0
var a = Array<Int64>(0, { _ => 0 })

func check(x: Int64): Bool {
    var prev: Int64 = 0
    var cnt: Int64 = 0
    for (i in 0..n) {
        if (cnt < k && a[i] - prev >= x) {
            cnt += 1
            prev = a[i]
        }
    }
    return cnt == k && l - prev >= x
}

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    n = first[0]
    l = first[1]
    k = Int64.parse(reader.readln().getOrThrow())
    a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    var lo: Int64 = 1
    var hi: Int64 = l
    while (lo < hi) {
        let mid = (lo + hi + 1) / 2
        if (check(mid)) {
            lo = mid
        } else {
            hi = mid - 1
        }
    }
    println(lo)
}
```

</details>
