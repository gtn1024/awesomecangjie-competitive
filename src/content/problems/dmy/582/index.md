---
oj: dmy
pid: '582'
title: 雪橇出发
difficulty: 普及-
tags:
  - 二分
  - 贪心
  - 前缀和
timeLimit: 2s
memoryLimit: 512m
---

> 对于 $100\%$ 的数据，$1\le N,Q\le 2\times 10^5$，$1\le R_i\le 10^9$，$1\le X\le 2\times 10^{14}$。

## 思路

每次询问给定驯鹿数 $X$，要求选出尽量多的雪橇，使它们的需求之和不超过 $X$。要派的车数最多，当然优先挑需求小的，即把 $R$ 升序排序后从最小的开始取。

排序后预处理前缀和 $\mathit{pre}_k$（最小的 $k$ 辆雪橇的需求之和）。$\mathit{pre}$ 单调递增，于是每次询问二分找最大的 $k$ 满足 $\mathit{pre}_k\le X$，即为答案。

注意 $X$ 与需求总和都可能达到 $10^{14}$ 级别，前缀和要用 64 位整数。$N,Q\le 2\times 10^5$，读入规模较大，使用快读更稳妥。

## 复杂度

排序与前缀和 $O(N\log N)$，每次询问二分 $O(\log N)$，总复杂度 $O((N+Q)\log N)$。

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
    let q = nextInt()
    let r = Array<Int64>(n, { _ => nextInt() })
    sort(r)
    let pre = Array<Int64>(n + 1, { _ => 0 })
    for (i in 0..n) {
        pre[i + 1] = pre[i] + r[i]
    }
    for (_ in 0..q) {
        let x = nextInt()
        var lo: Int64 = 0
        var hi: Int64 = n
        while (lo < hi) {
            let mid = (lo + hi + 1) / 2
            if (pre[mid] <= x) {
                lo = mid
            } else {
                hi = mid - 1
            }
        }
        println(lo)
    }
}
```

</details>
