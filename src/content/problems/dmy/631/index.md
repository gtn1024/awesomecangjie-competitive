---
oj: dmy
pid: '631'
title: 队伍分配
difficulty: 提高
tags:
  - 贪心
  - 双指针
  - 排序
timeLimit: 2s
memoryLimit: 512m
---

> 对于 $100\%$ 的数据，$1\le n\le 2\times 10^5$，$1\le a_i\le 10^9$。

## 思路

设队伍实力值统一为 $S$，实力总和为 $T$，最大实力值为 $M$。由于 $M$ 所在队伍的和不能超过 $S$，必有 $S\ge M$。而实力值等于 $S$ 的选手只能单独成队，于是按 $S$ 与 $M$ 的关系只有两类：

**情况 1：$S>M$**。此时没有任何选手能单独成队（$a_i\le M<S$），所有人两两配对，队伍数必为 $n/2$，故 $S=\dfrac{2T}{n}$ 被唯一确定（要求 $n$ 为偶数且 $2T$ 能被 $n$ 整除，且 $S>M$）。把实力值排序后，所有配对和相等当且仅当排序后首尾配对全部成立，即 $a_i+a_{n-1-i}=S$ 对所有 $i$ 成立，双指针 $O(n)$ 检验。可行则答案为 $n/2$。

**情况 2：$S=M$**。等于 $M$ 的选手单独成队，其余选手必须配成和为 $M$ 的对。排序后双指针贪心：右端点等于 $M$ 就记一个单队并右移，否则要求首尾之和等于 $M$ 同时内移，任何时刻不满足即不可行。可行时答案为 $\dfrac{n+\text{cnt}_M}{2}$。

两类情况取较小答案；都不可行输出 $-1$。

## 复杂度

总复杂度 $O(n\log n)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

```cangjie
import std.env.*
import std.convert.*
import std.sort.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    var total: Int64 = 0
    var mx: Int64 = a[0]
    for (x in a) {
        total += x
        if (x > mx) { mx = x }
    }
    sort(a)
    var ans: Int64 = -1
    // 情况 1：所有队伍都是双人队，S = 2*total/n，必须 > mx
    if (n % 2 == 0) {
        let s2 = 2 * total
        if (s2 % n == 0) {
            let s = s2 / n
            if (s > mx) {
                var ok = true
                var i: Int64 = 0
                var j: Int64 = n - 1
                while (i < j) {
                    if (a[i] + a[j] != s) { ok = false }
                    i += 1
                    j -= 1
                }
                if (ok) { ans = n / 2 }
            }
        }
    }
    // 情况 2：S = mx，等于 mx 的为单队伍，其余配对
    if (ans < 0 && total % mx == 0) {
        let s = mx
        var cntMx: Int64 = 0
        var ok = true
        var i: Int64 = 0
        var j: Int64 = n - 1
        while (i < j) {
            if (a[j] == s) {
                cntMx += 1
                j -= 1
            } else if (a[i] + a[j] == s) {
                i += 1
                j -= 1
            } else {
                ok = false
                break
            }
        }
        if (i == j) {
            if (a[i] == s) { cntMx += 1 } else { ok = false }
        }
        if (ok) { ans = (n + cntMx) / 2 }
    }
    println(ans)
}
```

</details>
