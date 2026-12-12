---
oj: dmy
pid: '591'
title: 表情接龙
difficulty: 入门
tags:
  - 二分
timeLimit: 1s
memoryLimit: 512m
---

> 对于 $100\%$ 的数据，$1\leq t\leq 10^4$，$1\leq k\leq 10^9$，$1\leq x\leq 10^{18}$。

## 思路

设发完前 $n$ 条消息后的累计表情数为 $f(n)$，则

$$
f(n)=\begin{cases}
\dfrac{n(n+1)}{2}, & n\leq k,\\[2ex]
\dfrac{k(k+1)}{2}+(n-k)k-\dfrac{(n-k)(n-k+1)}{2}, & n>k.
\end{cases}
$$

前一段是等差数列 $1,2,\ldots,k$ 的求和；后一段在 $\dfrac{k(k+1)}{2}$ 的基础上，依次加上 $k-1,k-2,\ldots,k-(n-k)$，同样用等差数列求和公式化简得到。

$f(n)$ 关于 $n$ 单调递增，因此「发完前 $n$ 条是否已达到门槛 $x$」具有单调性，可以直接在 $n\in[1,2k-1]$ 上二分，找第一个满足 $f(n)\geq x$ 的 $n$。

特判：全部消息的表情总数为 $k^2$，若 $x>k^2$，永远触发不了禁言，答案是 $2k-1$。

注意 $k\leq 10^9$、$x\leq 10^{18}$，中间计算要用 64 位整数。

## 复杂度

每组数据 $O(\log k)$，总复杂度 $O(t\log k)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

```cangjie
import std.env.*
import std.convert.*

func prefix(n: Int64, k: Int64): Int64 {
    if (n <= k) {
        return n * (n + 1) / 2
    }
    let m = n - k
    return k * (k + 1) / 2 + m * k - m * (m + 1) / 2
}

main() {
    let reader = getStdIn()
    let t = Int64.parse(reader.readln().getOrThrow())
    for (_ in 0..t) {
        let line = reader.readln().getOrThrow().split(" ", removeEmpty: true)
        let k = Int64.parse(line[0])
        let x = Int64.parse(line[1])
        if (x > k * k) {
            println(2 * k - 1)
            continue
        }
        var lo: Int64 = 1
        var hi: Int64 = 2 * k - 1
        while (lo < hi) {
            let mid = (lo + hi) / 2
            if (prefix(mid, k) >= x) {
                hi = mid
            } else {
                lo = mid + 1
            }
        }
        println(lo)
    }
}
```

</details>
