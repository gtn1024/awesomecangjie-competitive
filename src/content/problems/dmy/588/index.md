---
oj: dmy
pid: '588'
title: 双人组队
difficulty: 入门
tags:
  - 二分
  - 双指针
timeLimit: 2s
memoryLimit: 512m
---

> 数据规模：$1 \le t \le 10^4$，$1 \le n \le 2 \times 10^5$，$1 \le l \le r \le 10^9$，$1 \le a_i \le 10^9$，同一输入内 $\sum n \le 2 \times 10^5$。

## 思路

要求统计满足 $l \le a_i + a_j \le r$（$i < j$）的无序对数。

先把数组从小到大排序。排序后，对每个下标 $i$，满足条件的 $j$（$j > i$）在 $a[i+1..n)$ 中构成一个连续区间，可以用两次二分找出它的边界：

- 二分找到第一个满足 $a_i + a_j \ge l$ 的下标 `lo`；
- 二分找到第一个满足 $a_i + a_j > r$ 的下标 `hi`。

那么与 $a_i$ 配对的合法 $j$ 的数量就是 $\max(0, hi - lo)$，累加起来即为答案。只统计 $j > i$ 的部分，天然保证同一对选手只计一次。

## 复杂度

排序 $O(n \log n)$，每个下标做两次二分 $O(n \log n)$，总时间 $O(n \log n)$，空间 $O(1)$（不计读入的数组）。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

```cangjie
import std.env.*
import std.convert.*
import std.sort.*

func solve(): Unit {
    let reader = getStdIn()
    let params = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = params[0]
    let l = params[1]
    let r = params[2]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    sort(a)
    var ans: Int64 = 0
    for (i in 0..n) {
        // 双指针统计 a[i] + a[j] ∈ [l, r]（j > i）
        var lo = n
        var hi = n
        // 二分找最大 j 使 a[i] + a[j] <= r
        var j1 = i + 1
        var j2 = n
        while (j1 < j2) {
            let mid = (j1 + j2) / 2
            if (a[i] + a[mid] <= r) {
                j1 = mid + 1
            } else {
                j2 = mid
            }
        }
        hi = j1
        j1 = i + 1
        j2 = n
        while (j1 < j2) {
            let mid = (j1 + j2) / 2
            if (a[i] + a[mid] < l) {
                j1 = mid + 1
            } else {
                j2 = mid
            }
        }
        lo = j1
        if (hi > lo) {
            ans += hi - lo
        }
    }
    println(ans)
}

main() {
    let reader = getStdIn()
    let t = Int64.parse(reader.readln().getOrThrow())
    for (_ in 0..t) {
        solve()
    }
}
```

</details>
