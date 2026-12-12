---
oj: dmy
pid: "585"
title: 两份新年礼物
difficulty: 入门
tags:
  - 二分
timeLimit: 2s
memoryLimit: 512MB
---

## 数据规模

$1 \le N, M \le 2 \times 10^5$，$1 \le A_i, B_j \le 10^{18}$，$0 \le D \le 10^{18}$。

## 思路

要从两个货架各选一件礼物，价格分别为 $x$ 与 $y$，要求 $|x - y| \le D$，最大化 $x + y$。

把第二个货架的价格数组 $B$ 排序。对第一个货架中的每个价格 $x$，可选的 $y$ 落在区间 $[x - D, x + D]$ 内。由于目标是让总价最大，$x$ 固定时应当选区间内**最大**的 $y$，即 $B$ 中不超过 $x + D$ 的最大值；再检查它是否不小于 $x - D$ 即可。

在有序数组中用二分查找定位「不超过 $x + D$ 的最大元素」：找第一个大于 $x + D$ 的位置 $l$，若 $l > 0$ 则候选为 $B[l-1]$，且只需判断 $B[l-1] \ge x - D$ 是否成立，成立就用 $x + B[l-1]$ 更新答案。

注意用 64 位整数读入与求和，并初始答案为 $-1$ 以处理无解情况。

## 复杂度

排序 $O(M \log M)$，每个 $x$ 二分 $O(\log M)$，总复杂度 $O((N + M) \log M)$，空间 $O(M)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

```cangjie
import std.env.*
import std.convert.*
import std.sort.*

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let m = first[1]
    let d = first[2]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let b = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    sort(b)
    var ans: Int64 = -1
    for (x in a) {
        let lo = x - d
        let hi = x + d
        // 二分找 b 中 <= hi 的最大值
        var l: Int64 = 0
        var r: Int64 = m
        while (l < r) {
            let mid = (l + r) / 2
            if (b[mid] <= hi) {
                l = mid + 1
            } else {
                r = mid
            }
        }
        if (l > 0 && b[l - 1] >= lo) {
            let sum = x + b[l - 1]
            if (sum > ans) {
                ans = sum
            }
        }
    }
    println(ans)
}
```

</details>
