---
oj: dmy
pid: '620'
title: '[R86C]磁带'
difficulty: 入门
tags:
  - 模拟
  - 栈
timeLimit: 1s
memoryLimit: 512m
---

> 对于 $100\%$ 的数据，$1\leq q\leq 2\times 10^5$，$1\leq id,d\leq 10^9$。

## 思路

磁带上的歌曲天然构成一个栈：录歌在末尾追加，擦除从末尾向前进行。因此直接模拟即可：

- 用两个数组 `ids`、`durs` 作为栈，分别保存每首歌曲的名字与剩余时长；另维护当前录音总时长 `total` 与成功擦除次数 `succ`。
- 录歌指令 `+ id d`：把 $(id, d)$ 压入栈，`total += d`。
- 擦除指令 `- d`：若 `total < d` 则作废；否则 `succ += 1`，`total -= d`，然后从栈顶开始消去时长：栈顶歌曲剩余时长足够就减去 $d$ 并结束，否则整首弹出并继续消去余下的部分。

由于擦除可以只消去某首歌的一部分，被部分擦除的歌曲留在栈顶，后续指令继续作用在它上面，这正是题面要求的行为。

每首歌曲只会入栈一次、出栈一次，整个模拟是均摊线性的。

## 复杂度

时间复杂度 $O(q)$，空间复杂度 $O(q)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

```cangjie
import std.collection.*
import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let q = Int64.parse(reader.readln().getOrThrow())
    var ids = ArrayList<Int64>()
    var durs = ArrayList<Int64>()
    var total: Int64 = 0
    var succ: Int64 = 0
    for (_ in 0..q) {
        let parts = reader.readln().getOrThrow().split(" ", removeEmpty: true)
        if (parts[0] == "+") {
            let id = Int64.parse(parts[1])
            let d = Int64.parse(parts[2])
            ids.add(id)
            durs.add(d)
            total += d
        } else {
            let d = Int64.parse(parts[1])
            if (total >= d) {
                succ += 1
                total -= d
                var rest = d
                while (rest > 0) {
                    let last = durs.size - 1
                    if (durs[last] > rest) {
                        durs[last] = durs[last] - rest
                        rest = 0
                    } else {
                        rest -= durs[last]
                        ids.remove(at: last)
                        durs.remove(at: last)
                    }
                }
            }
        }
    }
    println("${succ} ${total}")
    for (i in 0..ids.size) {
        println("${ids[i]} ${durs[i]}")
    }
}
```

</details>
