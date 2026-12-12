---
oj: dmy
pid: "594"
title: 还要比几轮
difficulty: 普及
tags:
  - 二分
---

## 数据规模

$1 \le t \le 1000$，$1 \le n \le 10^5$，$0 \le a_i, b_i \le 100$，同一输入内 $\sum n \le 10^5$。

## 思路

设再比 $k$ 轮后总轮数为 $s = n + k$，则每个人都只计自己最高的 $m = s - \lfloor s/4 \rfloor$ 个分数。

题目问的是「有可能」追平或超过，所以按对蜗蜗最有利的局面估计：未来每轮蜗蜗都拿 $100$ 分、对手都拿 $0$ 分。此时两人的计分总分都是关于 $k$ 的确定值：

- 蜗蜗的分数多重集是「原 $a$ 加上 $k$ 个 $100$」。若 $m \le k$，最高的 $m$ 个全是 $100$，总分为 $100m$；否则为 $100k$ 加上 $a$ 中最大的 $m - k$ 个之和。
- 对手新增的都是 $0$ 分，最高的 $m$ 个就是 $b$ 中最大的 $\min(m, n)$ 个之和。

把 $a$、$b$ 分别降序排序并预处理前缀和，上述两个值都可以 $O(1)$ 求出。

可行性关于 $k$ 单调：$k$ 增大时 $m$ 单调不减，蜗蜗侧每次新增一个 $100$ 至多挤掉自己一个旧分，对手侧至多是把 $0$ 挤进计分，差距不会变差，因此可以**二分最小的可行 $k$**。上界取 $n$ 即可：$k = n$ 时 $m = 2n - \lfloor n/2 \rfloor \ge n$，蜗蜗计分总分 $100m \ge 100n$ 必然不低于对手总分。答案为 $0$（已经追平）的情形自然被二分覆盖。

## 复杂度

排序 $O(n \log n)$，每次判定 $O(1)$，二分 $O(\log n)$，每组数据总复杂度 $O(n \log n)$。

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

func solve() {
    let n = nextInt()
    let a = Array<Int64>(n, { _ => 0 })
    let b = Array<Int64>(n, { _ => 0 })
    for (i in 0..n) { a[i] = nextInt() }
    for (i in 0..n) { b[i] = nextInt() }
    sort(a, descending: true)
    sort(b, descending: true)
    let pa = Array<Int64>(n + 1, { _ => 0 })
    let pb = Array<Int64>(n + 1, { _ => 0 })
    for (i in 0..n) {
        pa[i + 1] = pa[i] + a[i]
        pb[i + 1] = pb[i] + b[i]
    }

    func check(k: Int64): Bool {
        let s = n + k
        let m = s - s / 4
        var ours: Int64 = 0
        if (m <= k) {
            ours = 100 * m
        } else {
            ours = 100 * k + pa[m - k]
        }
        let bn = if (m < n) { m } else { n }
        return ours >= pb[bn]
    }

    var lo: Int64 = 0
    var hi: Int64 = n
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

main() {
    gdata = getStdIn().readToEnd().getOrThrow().toArray()
    let t = nextInt()
    for (_ in 0..t) {
        solve()
    }
}
```

</details>
