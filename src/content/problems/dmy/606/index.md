---
oj: dmy
pid: '606'
title: 力量训练营
difficulty: 普及
tags:
  - 贪心
  - 二分
timeLimit: 2s
memoryLimit: 512m
---

> 对于 $100\%$ 的数据，$1\le X<Y\le 10^{18}$，$2\le A\le 10^{9}$，$1\le B\le 10^{9}$。

## 思路

答案具有单调性：如果能完成 $k$ 次训练，那么任意 $k'<k$ 次也一定可以完成（少练几次即可），因此可以二分答案 $k$，只需解决判定问题：能否安排 $k$ 次训练，使每次训练结束后的力量都小于 $Y$。

**贪心**：设 $k$ 次训练中做 $j$ 次乘法、$k-j$ 次加法。对于固定的 $j$，最优方案是**先做完全部 $j$ 次乘法，再做加法**：

- 若把某次加法挪到某次乘法之前，这部分增量 $B$ 之后会被乘上 $A$，只会让最终力量更大；而力量全程单调递增，过程中的最大值就是最终值。所以「先乘后加」时各次训练后的力量为 $X\cdot A,\dots,X\cdot A^j,X\cdot A^j+B,\dots$，最大值即最终值 $X\cdot A^j+(k-j)\cdot B$，是所有方案中最小的。

于是 $k$ 次可行，当且仅当存在 $j\in[0,k]$ 使得

$$
X\cdot A^j<Y\quad\text{且}\quad X\cdot A^j+(k-j)\cdot B<Y
$$

判定的时候枚举 $j$ 即可。由于 $A\ge 2$，每乘一次力量至少翻倍，$X\cdot A^j$ 超过 $10^{18}$ 只需约 $60$ 次，所以枚举到力量不小于 $Y$ 或即将溢出时就可以停，单次判定 $O(\log Y)$。

答案的上界：每次加法使力量增加 $B$，每次乘法使力量增加 $X\cdot A^j(A-1)\ge 1$，但乘法至多进行约 $60$ 次（之后必超过 $Y$），因此答案不超过 $\dfrac{Y-1-X}{B}+64$。

注意判断 $X\cdot A^j+(k-j)\cdot B<Y$ 时用除法形式 $(k-j)\le\dfrac{Y-1-X\cdot A^j}{B}$，枚举 $j$ 时先判断 $X\cdot A^j>Y/A$ 再乘，避免 64 位整数溢出。

## 复杂度

- 时间复杂度：$O(\log Y\log\log Y)$（二分次数乘单次判定枚举次数）。
- 空间复杂度：$O(1)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

```cangjie
import std.env.*
import std.convert.*

var x: Int64 = 0
var y: Int64 = 0
var a: Int64 = 0
var b: Int64 = 0

func check(k: Int64): Bool {
    var p = x
    var j: Int64 = 0
    while (j <= k) {
        if (p >= y) {
            break
        }
        let d = y - p
        if ((k - j) <= (d - 1) / b) {
            return true
        }
        if (p > y / a) {
            break
        }
        p = p * a
        j += 1
    }
    return false
}

main() {
    let reader = getStdIn()
    let inp = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    x = inp[0]
    y = inp[1]
    a = inp[2]
    b = inp[3]
    var lo: Int64 = 0
    var hi: Int64 = (y - 1 - x) / b + 64
    while (lo < hi) {
        let mid = (lo + hi + 1) / 2
        if (check(mid)) {
            lo = mid
        } else {
            hi = mid - 1
        }
    }
    println(lo)
}
```

</details>
