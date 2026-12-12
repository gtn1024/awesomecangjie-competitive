---
oj: dmy
pid: '586'
title: 计数器校准
difficulty: 入门
tags:
  - 二分
  - 前缀和
timeLimit: 2s
memoryLimit: 512m
---

> 对于 $100\%$ 的数据，$1\le N,Q\le 2\times 10^5$，$0\le A_i,X\le 10^9$。

## 思路

每次询问的答案是 $\sum_{i=1}^{N}|A_i-X|$。每次询问独立、都从初始读数开始，因此可以离线预处理。

把 $A$ 从小到大排序，并求出前缀和 $pre$。对询问 $X$，用二分找到第一个不小于 $X$ 的位置 $k$（即小于 $X$ 的元素个数），则：

$$
\sum_{i=1}^{N}|A_i-X| = X\cdot k - pre_k + (pre_N - pre_k) - X\cdot(N-k)
$$

即小于 $X$ 的部分每个贡献 $X-A_i$，大于等于 $X$ 的部分每个贡献 $A_i-X$，两段都用前缀和 $O(1)$ 算出。

## 复杂度

排序 $O(N\log N)$，每次询问一次二分 $O(\log N)$，总复杂度 $O((N+Q)\log N)$。答案最大约 $2\times10^{14}$，需要 64 位整数。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

```cangjie
import std.env.*
import std.convert.*
import std.sort.*

func lowerBound(a: Array<Int64>, x: Int64): Int64 {
    var lo: Int64 = 0
    var hi: Int64 = Int64(a.size)
    while (lo < hi) {
        let mid = (lo + hi) / 2
        if (a[Int64(mid)] < x) {
            lo = mid + 1
        } else {
            hi = mid
        }
    }
    return lo
}

main() {
    let reader = getStdIn()
    let nq = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = nq[0]
    let q = nq[1]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    sort(a)
    let pre = Array<Int64>(n + 1, { _ => 0 })
    for (i in 0..n) {
        pre[i + 1] = pre[i] + a[i]
    }
    for (_ in 0..q) {
        let x = Int64.parse(reader.readln().getOrThrow())
        let k = lowerBound(a, x)
        let ans = x * k - pre[k] + (pre[n] - pre[k]) - x * (n - k)
        println(ans)
    }
}
```

</details>
