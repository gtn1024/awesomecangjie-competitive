---
oj: dmy
pid: '599'
title: 最后一个箱子
difficulty: 入门
tags:
  - 贪心
  - 排序
timeLimit: 1s
memoryLimit: 512m
---

> 对于 $100\%$ 的数据，$2\le N\le 2\times 10^5$，$1\le A_i,B_j\le 10^9$。

## 思路

新箱子的容量没有上界，只需要是正整数，所以它一定能装下留给它的那一个玩具，其最小容量就是**被留下的那个玩具的大小**。问题转化为：留下哪个玩具，使得其余 $N-1$ 个玩具能一一装进 $N-1$ 个旧箱子，且留下的玩具尽量小。

把玩具和箱子都按从大到小排序，双指针贪心：依次考虑每个玩具，如果当前最大的剩余箱子能装下它，就装进去；否则把它留下给新箱子。正确性基于交换论证：

- 若最大箱子能装下当前最大玩具，把它装进去不会变差——在任何合法方案中把这两者交换过来依然合法。
- 当玩具放不下当前最大箱子时，任何箱子都装不下它，只能留下。
- 留下的玩具越小答案越优，因此贪心一路装到装不下为止，留下的自然是可行方案中最小的。

若贪心过程中出现**两个**放不下的玩具，说明旧箱子无论如何都装不下 $N-1$ 个玩具，输出 $-1$。否则恰好留下一个玩具，其大小即为答案。

## 复杂度

排序 $O(N\log N)$，双指针扫描 $O(N)$。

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
    let b = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    sort(a, descending: true)
    sort(b, descending: true)
    var j: Int64 = 0
    var leftover: Int64 = -1
    var bad = false
    for (i in 0..n) {
        if (j < n - 1 && b[j] >= a[i]) {
            j += 1
        } else {
            if (leftover != -1) {
                bad = true
                break
            }
            leftover = a[i]
        }
    }
    if (bad) {
        println(-1)
    } else {
        println(leftover)
    }
}
```

</details>
