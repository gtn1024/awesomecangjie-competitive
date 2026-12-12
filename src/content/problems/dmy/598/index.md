---
oj: dmy
pid: '598'
title: 正负接力
difficulty: 普及-
tags:
  - 贪心
timeLimit: 1s
memoryLimit: 512m
---

## 数据规模

对于 $100\%$ 的数据，$1\le t\le10^4$，$1\le n\le2\times10^5$，$-10^9\le a_i\le10^9$，$a_i\ne0$，且同一输入文件中 $\sum n\le2\times10^5$。

## 思路

贪心。

把序列按符号分成若干**极长的同号连续段**。取走的卡片要满足相邻符号相反，因此每段同号连续段里至多取一张，且相邻两段各取一张时符号必然相反。所以最多能取走的张数就是同号连续段的段数。

在段数固定的前提下要让元素和最大：每张取走的卡片的贡献相互独立，只需在每段内取**数值最大**的元素（正数段取最大的正数，负数段取最接近 $0$ 的负数），把各段最大值相加即为答案。

实现上从左到右扫描，维护当前段的最优值 $cur$：

- 若 $a_i$ 与 $cur$ 符号不同，说明进入新的一段，把 $cur$ 累加进答案，并令 $cur\gets a_i$；
- 否则 $a_i$ 与 $cur$ 同号，用 $a_i$ 与 $cur$ 中的较大值更新 $cur$。

扫描结束后把最后一个 $cur$ 累加进答案。

## 复杂度

每组数据时间复杂度 $O(n)$，空间复杂度 $O(1)$（不计读入）。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

```cangjie
import std.env.*
import std.convert.*

func solve(): Unit {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    var ans: Int64 = 0
    var cur: Int64 = a[0]
    for (i in 1..n) {
        if ((a[i] > 0) != (cur > 0)) {
            ans += cur
            cur = a[i]
        } else if (a[i] > cur) {
            cur = a[i]
        }
    }
    ans += cur
    println(ans)
}

main() {
    let t = Int64.parse(getStdIn().readln().getOrThrow())
    for (_ in 0..t) {
        solve()
    }
}
```

</details>
