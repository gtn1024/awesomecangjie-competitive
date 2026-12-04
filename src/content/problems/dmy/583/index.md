---
oj: dmy
pid: '583'
title: 水族箱加水
difficulty: 普及-
tags:
  - 二分
  - 前缀和
timeLimit: 2s
memoryLimit: 512m
---

> 对于 $100\%$ 的数据，$1\le t\le 10^4$，$1\le n\le 2\times 10^5$，$1\le x,a_i\le 10^9$，同一输入内 $\sum n\le 2\times 10^5$。

## 思路

把水位升到高度 $h$ 所需的水量为

$$
\text{cost}(h)=\sum_{i=1}^{n}\max(0,\ h-a_i)
$$

它是关于 $h$ 的单调不减函数，因此可以二分答案：找到最大的整数 $h$ 使得 $\text{cost}(h)\le x$。

快速计算 $\text{cost}(h)$：把 $a$ 排序并预处理前缀和。设 $cnt$ 为严格小于 $h$ 的柱子数（在有序数组中二分即得），则

$$
\text{cost}(h)=h\cdot cnt-\sum_{i\le cnt}a_i
$$

即只需对有序数组做一次二分查找加一次前缀和查询，$O(\log n)$ 完成判定。

答案下界是 $1$（因为 $a_i\ge 1$，$h=1$ 时不需要加水），上界取 $\max a_i+x$（全部水浇在同一列也不会超过这个高度）。

## 复杂度

每组数据排序 $O(n\log n)$，二分答案 $\log(\max a+x)$ 次，每次判定 $O(\log n)$。总复杂度 $O(n\log n)$，$\sum n\le 2\times 10^5$，轻松通过。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

```cangjie
import std.convert.*
import std.env.*
import std.sort.*

func solve(reader: ConsoleReader): Unit {
    let nx = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = nx[0]
    let x = nx[1]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    sort(a)
    // pre[i] = a[0..i) 的前缀和
    let pre = Array<Int64>(n + 1, { _ => 0 })
    for (i in 0..n) {
        pre[i + 1] = pre[i] + a[i]
    }
    // 水位 h 所需水量：cnt 根柱子低于 h，cost = h*cnt - pre[cnt]
    func cost(h: Int64): Int64 {
        // 找 a[i] < h 的个数（lower_bound）
        var lo = 0
        var hi = n
        while (lo < hi) {
            let mid = (lo + hi) / 2
            if (a[mid] < h) {
                lo = mid + 1
            } else {
                hi = mid
            }
        }
        return h * lo - pre[lo]
    }
    var hi = a[n - 1] + x
    var ans = 1
    var lo = 1
    while (lo <= hi) {
        let mid = (lo + hi) / 2
        if (cost(mid) <= x) {
            ans = mid
            lo = mid + 1
        } else {
            hi = mid - 1
        }
    }
    println(ans)
}

main() {
    let reader = getStdIn()
    let t = Int64.parse(reader.readln().getOrThrow())
    for (_ in 0..t) {
        solve(reader)
    }
}
```

</details>
