---
oj: dmy
pid: "592"
title: 毒效倒计时
difficulty: 入门
tags:
  - 二分
timeLimit: 2s
memoryLimit: 512MB
---

## 数据规模

对于 100% 的数据，$1 \le t \le 1000$，$1 \le n \le 100$，$1 \le h \le 10^{18}$，$1 \le a_1 < a_2 < \cdots < a_n \le 10^9$。

## 思路

本题是经典的「二分答案」模型：毒效时间 $k$ 越大，总伤害必然越大（单调性），因此可以在 $[1, h]$ 上二分最小的、使总伤害达到 $h$ 的 $k$。

判断某个 $k$ 是否可行的方法：每次攻击产生区间 $[a_i, a_i + k - 1]$ 的中毒时间，被刷新相当于区间取并集。逐次累加即可：

- 第 $i$ 次攻击（$i < n$）实际贡献 $\min(k, a_{i+1} - a_i)$ 秒伤害——毒效要么持续满 $k$ 秒后被下一次攻击刷新，要么在中途（间隔不足 $k$ 秒时）被直接覆盖；
- 最后一次攻击贡献完整的 $k$ 秒。

累加过程中一旦伤害达到 $h$ 即可提前返回，同时防止累加溢出（虽然本题 $n \le 100$、$k \le h \le 10^{18}$，直接累加也不会溢出，提前退出只是顺手优化）。

由于 $h$ 最大 $10^{18}$，二分约 $\lceil \log_2 h \rceil \approx 60$ 次，每次判断 $O(n)$。

## 复杂度

每组数据 $O(n \log h)$，总复杂度 $O(t \cdot n \log h)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

```cangjie
import std.convert.*
import std.env.*

func solve(reader: ConsoleReader): Unit {
    let parts = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = parts[0]
    let h = parts[1]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    // 判断毒效持续 k 秒时，总伤害（中毒秒数）是否达到 h
    func enough(k: Int64): Bool {
        var dmg: Int64 = 0
        for (i in 0..(n - 1)) {
            let gap = a[i + 1] - a[i]
            dmg += if (gap < k) { gap } else { k }
            if (dmg >= h) {
                return true
            }
        }
        dmg += k
        return dmg >= h
    }

    var lo: Int64 = 1
    var hi: Int64 = h
    while (lo < hi) {
        let mid = lo + (hi - lo) / 2
        if (enough(mid)) {
            hi = mid
        } else {
            lo = mid + 1
        }
    }
    println(lo)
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
