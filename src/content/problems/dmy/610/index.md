---
oj: dmy
pid: '610'
title: 相邻的糖果盒
difficulty: 普及-
tags:
  - 贪心
timeLimit: 2s
memoryLimit: 512m
---

> 数据规模：$2 \le N \le 10^5$，$0 \le a_i, x \le 10^9$。

## 思路

从左到右扫描每个盒子。处理到第 $i$ 个盒子时，第 $i-1$ 个盒子的数量已经确定（只可能减少，不会增加），若 $a_{i-1} + a_i > x$，就需要从这两个盒子里共吃掉 $d = a_{i-1} + a_i - x$ 颗糖。

优先从第 $i$ 个（当前）盒子里吃：第 $i$ 个盒子只影响 $(i-1, i)$ 和 $(i, i+1)$ 两对约束，而第 $i-1$ 个盒子还影响 $(i-2, i-1)$ 这对已经满足的约束。把减少量尽量压在更靠右的盒子上，绝不会让后面的处理变得更差，所以这样贪心是最优的。

如果 $a_i$ 全部吃完还不够（$d > a_i$），说明超出的部分必须由 $a_{i-1}$ 承担。此时从 $a_{i-1}$ 中再吃掉剩余的 $d - a_i$ 颗即可——由于只是减少，约束 $(i-2, i-1)$ 依然成立。

每次处理 $O(1)$，一趟扫完即得最少吃的糖果数。

## 复杂度

- 时间复杂度：$O(N)$
- 空间复杂度：$O(N)$（存数组）

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

```cangjie
import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true)
    let n = Int64.parse(first[0])
    let x = Int64.parse(first[1])
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    var ans: Int64 = 0
    for (i in 1..n) {
        if (a[i - 1] + a[i] > x) {
            var d = a[i - 1] + a[i] - x
            let e = if (d < a[i]) { d } else { a[i] }
            a[i] -= e
            d -= e
            ans += e
            if (d > 0) {
                a[i - 1] -= d
                ans += d
            }
        }
    }
    println(ans)
}
```

</details>
