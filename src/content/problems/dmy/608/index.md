---
oj: dmy
pid: '608'
title: 从一个 1 开始
difficulty: 普及
tags:
  - 贪心
timeLimit: 2s
memoryLimit: 512m
---

## 数据规模

$1\le t\le 1000$，$1\le n,c_i\le 2\times 10^5$，$\sum n\le 2\times 10^5$。

## 思路

注意插入新数时「可以插在任意位置，原来的数相对顺序不变」，所以最终序列的**顺序**总是可以满足的：每添出一个新数，把它插到目标位置上即可。因此问题只与多重集合有关：能否从 $\{1\}$ 出发，每次把若干个已有数之和加入集合，最终恰好得到 $c$ 的多重集合。

把 $c$ 从小到大排序后贪心扫描，维护 $s$ 表示「当前纸上所有数之和」：

- $v=1$：永远可以。初始就有 $1$，而且选一个位置上的 $1$ 就能再添出一个 $1$。
- $v>1$：当且仅当 $v\le s$ 时可以。

**必要性**：添出 $v$ 时只能选值小于 $v$ 的数（所有数为正，选了一个不小于 $v$ 的数之和就超过 $v$ 了）。轮到 $v$ 时，值严格小于 $v$ 的数至多是已扫描的那些，其总和为 $s$；若 $v>s$ 则凑不出 $v$。

**充分性**：归纳可得扫描到任意位置时，$0$ 到 $s$ 之间的每个整数都能由已有数凑出。初始 $\{1\}$ 显然成立；加入一个 $v\le s$ 的数后，$[0,s]$ 与 $[v,v+s]$ 衔接覆盖 $[0,s+v]$。于是 $v\le s$ 时 $v$ 本身一定能凑出。

若序列中没有 $1$，第一个元素就满足 $v>1$ 且 $s=0$，直接判 `NO`，与上述规则一致。

## 复杂度

排序 $O(n\log n)$，扫描 $O(n)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

```cangjie
import std.env.*
import std.convert.*
import std.sort.*

func solve(reader: ConsoleReader) {
    reader.readln().getOrThrow()
    let c = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    sort(c)
    var s: Int64 = 0
    var ok = true
    for (v in c) {
        if (v == 1) {
            s += 1
        } else if (v <= s) {
            s += v
        } else {
            ok = false
            break
        }
    }
    println(if (ok) { "YES" } else { "NO" })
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
