---
oj: dmy
pid: '609'
title: 怪兽挡路
difficulty: 普及+
tags:
  - 贪心
  - 二分答案
timeLimit: 2s
memoryLimit: 512m
---

> 数据规模：$1 \le N \le 10^5$，$1 \le H \le 10^9$，$1 \le a_i \le b_i \le 10^9$。

## 思路

直接求最少攻击次数不好下手，反过来问「$k$ 次攻击最多能造成多少伤害」就很清晰，伤害关于 $k$ 单调递增，可以 **二分答案**。

设 $a_{\max}$ 是所有刀中最大的挥砍伤害。最优策略里挥砍一定只用挥砍伤害最大的那把刀，并且把它留到最后一次攻击再投出（投出前的挥砍都能享受 $a_{\max}$）。于是 $k$ 次攻击的最优伤害可以统一写成：

$$
k \cdot a_{\max} + \sum_{\text{被投出的刀 } i} (b_i - a_{\max})
$$

即先假设 $k$ 次全部用最强的刀挥砍，再把其中一些攻击换成投掷。投出第 $i$ 把刀的 **净收益** 是 $b_i - a_{\max}$：收益为正才值得投，且 $k$ 次攻击最多投 $k$ 把刀（包括 $a_{\max}$ 那把刀自己，投它同样净赚 $b_i - a_{\max}$，之前的挥砍不受影响）。

预处理：收集所有 $b_i > a_{\max}$ 的刀的收益 $b_i - a_{\max}$，从大到小排序并求前缀和 $\textit{pre}$。判定 $k$ 是否可行只需取前 $\min(k, \text{收益个数})$ 项：

$$
k \cdot a_{\max} + \textit{pre}[\min(k, m)] \ge H
$$

二分下界为 $1$，上界为 $H$（$a_i \ge 1$，全程挥砍 $H$ 次必然能打倒怪兽）。

## 复杂度

排序 $O(N \log N)$，之后每次判定 $O(1)$，二分约 $\log H \le 30$ 次。总复杂度 $O(N \log N)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

```cangjie
import std.env.*
import std.collection.*
import std.convert.*
import std.sort.*

var h: Int64 = 0
var aMax: Int64 = 0
var pre = Array<Int64>(1, { _ => 0 })

func check(k: Int64): Bool {
    let t = if (k < Int64(pre.size - 1)) { k } else { Int64(pre.size - 1) }
    return k * aMax + pre[t] >= h
}

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = first[0]
    h = first[1]
    let a = Array<Int64>(n, { _ => 0 })
    let b = Array<Int64>(n, { _ => 0 })
    for (i in 0..n) {
        let line = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        a[i] = line[0]
        b[i] = line[1]
    }
    for (i in 0..n) {
        if (a[i] > aMax) {
            aMax = a[i]
        }
    }
    var d = ArrayList<Int64>()
    for (i in 0..n) {
        if (b[i] > aMax) {
            d.add(b[i] - aMax)
        }
    }
    let da = d.toArray()
    sort(da, descending: true)
    pre = Array<Int64>(da.size + 1, { _ => 0 })
    for (i in 0..da.size) {
        pre[i + 1] = pre[i] + da[i]
    }
    var lo: Int64 = 1
    var hi: Int64 = h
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
