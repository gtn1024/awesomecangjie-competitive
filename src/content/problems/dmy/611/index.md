---
oj: dmy
pid: '611'
title: 最后一次写入
difficulty: 普及-
tags:
  - 贪心
timeLimit: 2s
memoryLimit: 512m
---

> 数据规模：$1 \le t \le 10^4$，$1 \le n, m \le 10^5$，$\sum n, \sum m \le 2 \times 10^5$。

## 思路

每个位置 $p$ 最终被写入的次数记为 $cnt_p$。若 $cnt_p = 0$，该位置保持原样；否则该位置的最终字母，就是所有写到 $p$ 的字母中**最后一次**写下的那个——至于哪一次算「最后」，完全由我们安排顺序决定。

把 $c$ 中的字母从小到大排序，用指针 $j$ 指向剩余字母中最小的，指针 $k$ 指向剩余字母中最大的。按下标 $p$ 从小到大的顺序处理每个 $cnt_p > 0$ 的位置：

- 让 $p$ 的最终字母取当前最小的剩余字母 $c_j$，这一定不劣：字典序比较从前往后，越靠前的位置用越小的字母越优；
- 剩下 $cnt_p - 1$ 次写入都是「浪费」的（会被覆盖），把当前最大的 $cnt_p - 1$ 个剩余字母从尾部划走即可。把大字母浪费掉、把小字母留给后面的位置，同样不会更劣。

这样每个位置 $p$ 恰好消耗 $cnt_p$ 个字母，最终字符串即所求。

## 复杂度

- 时间复杂度：$O(n + m \log m)$
- 空间复杂度：$O(n + m)$

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

```cangjie
import std.env.*
import std.convert.*
import std.sort.*

main() {
    let reader = getStdIn()
    let t = Int64.parse(reader.readln().getOrThrow())
    for (_ in 0..t) {
        let nm = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let n = nm[0]
        let m = nm[1]
        let s = reader.readln().getOrThrow().toArray()
        let ind = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let c = reader.readln().getOrThrow().toArray()
        sort(c)
        let cnt = Array<Int64>(n + 1, { _ => 0 })
        for (i in 0..m) {
            cnt[ind[i]] += 1
        }
        var j: Int64 = 0
        var k: Int64 = m - 1
        for (p in 1..=n) {
            if (cnt[p] > 0) {
                s[p - 1] = c[j]
                j += 1
                k -= cnt[p] - 1
            }
        }
        println(String.fromUtf8(s))
    }
}
```

</details>
