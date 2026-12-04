---
oj: dmy
pid: '590'
title: 数字复制机
difficulty: 普及
tags:
  - 二分
timeLimit: 1s
memoryLimit: 512m
---

> 对于 $100\%$ 的数据，$1\leq t\leq 1000$，$1\leq n\leq 10^9$。

## 思路

屏幕上最初只有一个数 $1$。两种操作里，加 $1$ 只让总和多 $1$，而复制能把一个数的值整个加进总和，所以高效的策略是：**先把唯一的那个数从 $1$ 加到 $v$（花 $v-1$ 次操作），再把它复制若干次**。

反过来也成立：任何把加 $1$ 操作分散到多个数、或者复制之后再继续加的操作序列，都不会更优。因为复制之后，屏幕上有多个数，此时再加 $1$ 只影响其中一个数；而先把一个数加到 $v$ 再复制，相当于让之前的每次加 $1$ 都被后续复制「放大」了。

于是设一共做 $k$ 次操作，其中 $v-1$ 次用于加 $1$，$k-v+1$ 次用于复制，最终屏幕上有 $k-v+2$ 个 $v$，总和为

$$v\cdot(k-v+2)$$

关于 $v$ 是开口向下的二次函数，当 $v=\lfloor(k+2)/2\rfloor$ 时取到最大值

$$f(k)=\left\lfloor\frac{k+2}{2}\right\rfloor\cdot\left\lfloor\frac{k+3}{2}\right\rfloor$$

$f(k)$ 关于 $k$ 单调不降，因此答案就是满足 $f(k)\geq n$ 的最小 $k$，直接二分 $k$ 即可。$n=1$ 时一开始就已达标，答案为 $0$。

由于 $n\leq 10^9$，答案不超过 $7\times 10^4$，二分上界取 $70000$ 足够。

## 复杂度

每组测试用例 $O(\log n)$，总复杂度 $O(t\log n)$，空间复杂度 $O(1)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

```cangjie
import std.env.*
import std.convert.*

// k 次操作能达到的最大总和：max_v v * (k - v + 2) = (k+2)^2 / 4 向下取整
func maxSum(k: Int64): Int64 {
    let h = k + 2
    return h / 2 * ((h + 1) / 2)
}

func solve(n: Int64): Int64 {
    if (n <= 1) {
        return 0
    }
    var lo: Int64 = 1
    var hi: Int64 = 70000
    while (lo < hi) {
        let mid = (lo + hi) / 2
        if (maxSum(mid) >= n) {
            hi = mid
        } else {
            lo = mid + 1
        }
    }
    return lo
}

main() {
    let reader = getStdIn()
    let t = Int64.parse(reader.readln().getOrThrow())
    for (_ in 0..t) {
        let n = Int64.parse(reader.readln().getOrThrow())
        println(solve(n))
    }
}
```

</details>
