---
oj: dmy
pid: '629'
title: 对称图案
difficulty: 入门
tags:
  - 枚举
  - 模拟
timeLimit: 1s
memoryLimit: 512m
---

> 对于 $100\%$ 的数据，$1\le h,w\le 50$，$1\le k\le\min(h,w)$。

## 思路

数据规模极小（$h,w\le 50$），直接暴力即可。

「对称图案」要求区域关于主对角线对称，即对所有 $1\le i,j\le k$ 都有 $(i,j)$ 与 $(j,i)$ 颜色相同。由于 $k\le 50$，一共有至多 $51\times 51\approx 2600$ 个 $k\times k$ 区域，每个区域检查 $k\times k\le 2500$ 对格子，总比较次数不超过约 $6\times 10^6$，轻松通过。

对每个区域的左上角位置枚举，逐对比较主对角线两侧的元素：出现任一对不等即判定该区域不对称，否则计数加一。

## 复杂度

- 时间复杂度 $O(hw\cdot k^2)$，最大约 $6\times 10^6$ 次操作。
- 空间复杂度 $O(hw)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

```cangjie
import std.env.*
import std.convert.*

main() {
    let line = getStdIn().readln().getOrThrow().split(" ", removeEmpty: true)
    let h = Int64.parse(line[0])
    let w = Int64.parse(line[1])
    let k = Int64.parse(line[2])
    var g = Array<Array<UInt8>>(h, { _ => Array<UInt8>(w, { _ => 0 }) })
    for (i in 0..h) {
        let s = getStdIn().readln().getOrThrow()
        for (j in 0..w) {
            g[i][j] = s[j]
        }
    }
    var ans: Int64 = 0
    for (i in 0..(h - k + 1)) {
        for (j in 0..(w - k + 1)) {
            var ok = true
            for (a in 0..k) {
                for (b in (a + 1)..k) {
                    if (g[i + a][j + b] != g[i + b][j + a]) {
                        ok = false
                    }
                }
            }
            if (ok) {
                ans += 1
            }
        }
    }
    println(ans)
}
```

</details>
