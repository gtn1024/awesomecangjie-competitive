---
oj: dmy
pid: '597'
title: 蜗蜗修台阶
difficulty: 普及
tags:
  - 贪心
timeLimit: 1s
memoryLimit: 512m
---

## 数据规模

对于 $100\%$ 的数据，$1\le N\le10^5$，$1\le H_i\le10^9$。

## 思路

贪心。从左到右依次确定每个台阶的最终高度，并保证已经确定的高度序列不下降。

对每个台阶 $i$，它只能保持 $H_i$ 或削低为 $H_i-1$。设前一个台阶的最终高度为 $prev$，当前台阶要满足最终高度 $\ge prev$：

- 若 $H_i-1\ge prev$，削低后仍然合法。削低只会让台阶更低，对后面的台阶只会更宽松、绝无坏处，所以贪心选择削低，令 $prev\gets H_i-1$；
- 否则若 $H_i\ge prev$，保持原高度，令 $prev\gets H_i$；
- 否则两个选择都不满足 $\ge prev$，输出 `No`。

若全部台阶处理完都合法，输出 `Yes`。

正确性：前一个台阶越低，对后面的限制越弱，因此「能削低就削低」不会让后续出现本来可行的方案变得不可行；而一旦两种选择都无法满足 $\ge prev$，任何方案都不可行。

## 复杂度

时间 $O(N)$，空间 $O(N)$（读入数组）。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

```cangjie
import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let h = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    var prev: Int64 = 0
    var ok = true
    for (i in 0..n) {
        if (h[i] - 1 >= prev) {
            prev = h[i] - 1
        } else if (h[i] >= prev) {
            prev = h[i]
        } else {
            ok = false
            break
        }
    }
    if (ok) {
        println("Yes")
    } else {
        println("No")
    }
}
```

</details>
