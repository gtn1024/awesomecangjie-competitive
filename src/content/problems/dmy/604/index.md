---
oj: dmy
pid: '604'
title: 棋子巡线
difficulty: 普及
tags:
  - 贪心
  - 排序
timeLimit: 2s
memoryLimit: 512m
---

> 对于 $100\%$ 的数据，$1\le N,M\le 10^5$，$-10^5\le X_i\le 10^5$，且目标坐标互不相同。

## 思路

把 $M$ 个目标坐标从小到大排序，记为 $p_1 < p_2 < \cdots < p_M$。

一枚棋子负责巡查的目标必然可以取排序后的一个**连续段**（否则两枚棋子的区间交叉，交换后不会更差）。对一段连续目标 $[p_l, p_r]$，把棋子起点放在段内某个端点上，一路走过去即可，最少移动次数就是区间长度 $p_r - p_l$。

于是问题变成：把排序后的 $M$ 个点划分成不超过 $N$ 个连续段，最小化各段区间长度之和。

如果只用一枚棋子，答案是总跨度 $p_M - p_1$。每多一枚棋子，就可以在某个相邻间隙 $g_i = p_{i+1} - p_i$ 处把段断开，这段间隙的长度就不用走了。用 $N$ 枚棋子最多可以断开 $N - 1$ 个间隙，贪心选最大的 $N - 1$ 个间隙即可：

$$
\text{答案} = (p_M - p_1) - \sum \text{最大的 } N-1 \text{ 个间隙}
$$

特判 $N \ge M$ 时，每个目标放一个棋子，答案为 $0$。

## 复杂度

排序 $O(M \log M)$，其余 $O(M)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

```cangjie
import std.env.*
import std.convert.*
import std.sort.*

main() {
    let reader = getStdIn()
    let nm = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = nm[0]
    let m = nm[1]
    let xs = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    sort(xs)
    if (n >= m) {
        println(0)
    } else {
        var gaps = Array<Int64>(m - 1, { i => xs[i + 1] - xs[i] })
        sort(gaps, descending: true)
        var ans = xs[m - 1] - xs[0]
        for (i in 0..(n - 1)) {
            ans -= gaps[i]
        }
        println(ans)
    }
}
```

</details>
