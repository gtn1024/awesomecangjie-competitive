---
oj: dmy
pid: "589"
title: 睡了多久
difficulty: 入门
tags:
  - 二分
  - 前缀和
timeLimit: 2s
memoryLimit: 512MB
---

## 数据规模

$3 \le N < 2 \times 10^5$ 且 $N$ 为奇数，$0 = A_1 < A_2 < \cdots < A_N \le 10^9$，$1 \le Q \le 2 \times 10^5$，$0 \le l \le r \le A_N$。

## 思路

第 $i$ 段睡眠从 $A_{2i}$ 持续到 $A_{2i+1}$（$1 \le i \le (N-1)/2$），所有睡眠段互不相交。

定义 $f(x)$ 为区间 $[0, x]$ 内睡觉的总分钟数，则每次询问 $[l, r]$ 的答案就是 $f(r) - f(l)$，问题转化为快速计算 $f(x)$。

先预处理出每段睡眠时长 $A_{2i+1} - A_{2i}$ 的前缀和 $pre$。对给定的 $x$，在 $A$ 中二分找到最后一个满足 $A_i \le x$ 的下标 $i$：

- 已经完整结束的睡眠段数为 $\lfloor (i-1)/2 \rfloor$（段 $j$ 完整结束当且仅当 $A_{2j+1} \le x$，即 $2j+1 \le i$），这部分时长直接取前缀和；
- 若 $i$ 为偶数，说明 $x$ 落在第 $i/2$ 段睡眠内部（$A_i$ 是入睡时刻），还要额外加上 $x - A_i$。

$x \le 0$ 时 $f(x) = 0$。

由于 $N, Q$ 均达到 $2 \times 10^5$，读入需要用手写快读，避免逐行 `split` 带来的常数开销。

## 复杂度

预处理 $O(N)$，每次询问两次二分 $O(\log N)$，总时间 $O((N + Q) \log N)$，空间 $O(N)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

```cangjie
import std.env.*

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

var a = Array<Int64>(0, { _ => 0 })
var pre = Array<Int64>(0, { _ => 0 })
var n: Int64 = 0

// 睡过的总时长，范围 [0, x]
func slept(x: Int64): Int64 {
    if (x <= 0) {
        return 0
    }
    // 找到最后一个 <= x 的 A_i 下标（1-based），i in 1..=n
    var lo: Int64 = 1
    var hi: Int64 = n
    while (lo < hi) {
        let mid = (lo + hi + 1) / 2
        if (a[mid] <= x) {
            lo = mid
        } else {
            hi = mid - 1
        }
    }
    let i = lo
    // 完整睡眠段数：段 j 从 A_{2j} 到 A_{2j+1}，j in 1..=(n-1)/2
    // 已完整结束的段：A_{2j+1} <= x，即 2j+1 <= i
    let full = (i - 1) / 2
    var ans = pre[Int64(full)]
    if (i % 2 == 0) {
        // 正处于第 (i/2) 段睡眠中（A_i 是入睡点）
        ans += x - a[i]
    }
    return ans
}

main() {
    gdata = getStdIn().readToEnd().getOrThrow().toArray()
    n = nextInt()
    let nn = n
    a = Array<Int64>(nn + 1, { _ => 0 })
    pre = Array<Int64>(nn + 1, { _ => 0 })
    for (i in 1..=nn) {
        a[i] = nextInt()
    }
    for (i in 1..=(nn - 1) / 2) {
        pre[i] = pre[i - 1] + a[2 * i + 1] - a[2 * i]
    }
    let q = nextInt()
    for (_ in 0..q) {
        let l = nextInt()
        let r = nextInt()
        println(slept(r) - slept(l))
    }
}
```

</details>
