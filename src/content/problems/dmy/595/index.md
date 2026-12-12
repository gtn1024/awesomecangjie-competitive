---
oj: dmy
pid: '595'
title: 两张倍数表
difficulty: 普及
tags:
  - 二分
timeLimit: 1s
memoryLimit: 512m
---

## 数据规模

对于 $100\%$ 的数据，$1\le N,M\le10^8$ 且 $N\ne M$，$1\le K\le10^{10}$。

## 思路

直接模拟两张表显然不可行，考虑**二分答案**。

设 $f(x)$ 表示不超过 $x$ 的正整数中，恰好在一张表上出现的数的个数。$N$ 的倍数有 $\lfloor x/N\rfloor$ 个，$M$ 的倍数有 $\lfloor x/M\rfloor$ 个，而 $\operatorname{lcm}(N,M)$ 的倍数在两张表上都出现，要各减去一次，即减去 $2\lfloor x/\operatorname{lcm}(N,M)\rfloor$：

$$f(x)=\left\lfloor\frac{x}{N}\right\rfloor+\left\lfloor\frac{x}{M}\right\rfloor-2\left\lfloor\frac{x}{\operatorname{lcm}(N,M)}\right\rfloor$$

$f(x)$ 关于 $x$ 单调不降，因此二分找最小的 $x$ 使得 $f(x)\ge K$，这个 $x$ 一定在恰好一张表上，就是答案。

上界可以取 $K\cdot\max(N,M)$：设 $m=\max(N,M)$，$g=\gcd(N,M)$，因为 $N\ne M$ 且 $g\mid m$，所以 $m\ge 2g$，于是

$$f(Km)=K\left(1+\frac{m-2g}{n}\right)\ge K$$

其中 $n=\min(N,M)$。答案最大约 $10^{18}$，用 `Int64` 即可；注意 $\operatorname{lcm}$ 用 `n / g * m` 的顺序计算避免中间溢出。

## 复杂度

时间复杂度 $O(\log(K\cdot\max(N,M)))$，空间复杂度 $O(1)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

```cangjie
import std.env.*
import std.convert.*

func gcd(a: Int64, b: Int64): Int64 {
    var x = a
    var y = b
    while (y != 0) {
        let t = x % y
        x = y
        y = t
    }
    return x
}

main() {
    let reader = getStdIn()
    let p = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ s: String => Int64.parse(s) })
    let n = p[0]
    let m = p[1]
    let k = p[2]
    let g = gcd(n, m)
    let lcm = n / g * m

    // 不超过 x 的、恰好在一张表上的数的个数
    func count(x: Int64): Int64 {
        return x / n + x / m - 2 * (x / lcm)
    }

    var lo: Int64 = 1
    var hi: Int64 = k * (if (n > m) { n } else { m })
    while (lo < hi) {
        let mid = lo + (hi - lo) / 2
        if (count(mid) >= k) {
            hi = mid
        } else {
            lo = mid + 1
        }
    }
    println(lo)
}
```

</details>
