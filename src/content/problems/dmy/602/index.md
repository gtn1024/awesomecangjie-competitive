---
oj: dmy
pid: '602'
title: 一枚印章
difficulty: 普及
tags:
  - 贪心
timeLimit: 2s
memoryLimit: 512m
---

> 对于 $100\%$ 的数据，$1\le N\le 10^9$，$0\le M\le\min(N,2\times 10^5)$。

## 思路

蓝格把纸带隔成若干段连续的白格，设各段长度为 $L_1,L_2,\ldots,L_r$。每一段必须被盖章覆盖，而不同段之间互不影响，因此总次数为各段次数之和。

关键观察：每次盖章覆盖**恰好** $k$ 个连续格子，且这段不能包含蓝格，所以印章宽度 $k$ 不能超过任何一段的长度，即 $k\le\min_i L_i$。而长度为 $L$ 的段用宽度 $k$ 的印章需要 $\lceil L/k\rceil$ 次，它关于 $k$ 单调不增，因此总次数 $\sum_i\lceil L_i/k\rceil$ 也关于 $k$ 单调不增。

于是最优选择就是 $k=\min_i L_i$，答案为：

$$
\sum_i \left\lceil \frac{L_i}{\min_j L_j} \right\rceil
$$

把蓝格编号排序后扫描相邻蓝格之间的间隙（包括首尾两端），得到所有长度大于 $0$ 的段即可。若没有白格段，答案为 $0$。

## 复杂度

排序 $O(M\log M)$，扫描与统计 $O(M)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

```cangjie
import std.env.*
import std.convert.*
import std.sort.*
import std.collection.*

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = first[0]
    let m = first[1]
    var a = Array<Int64>(0, { _ => 0 })
    if (m > 0) {
        a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        sort(a)
    }
    let lens = ArrayList<Int64>()
    var prev: Int64 = 0
    for (x in a) {
        let l = x - prev - 1
        if (l > 0) {
            lens.add(l)
        }
        prev = x
    }
    let last = n - prev
    if (last > 0) {
        lens.add(last)
    }
    if (lens.size == 0) {
        println(0)
    } else {
        var mn = lens[0]
        for (l in lens) {
            if (l < mn) {
                mn = l
            }
        }
        var ans: Int64 = 0
        for (l in lens) {
            ans += (l + mn - 1) / mn
        }
        println(ans)
    }
}
```

</details>
