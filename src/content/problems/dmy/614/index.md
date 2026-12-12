---
oj: dmy
pid: '614'
title: 群岛断桥
difficulty: 普及-
tags:
  - 贪心
timeLimit: 2s
memoryLimit: 512m
---

> 数据规模：$2 \le N \le 10^5$，$1 \le M \le 10^5$，$1 \le a_i < b_i \le N$，所有 $(a_i, b_i)$ 互不相同。

## 思路

岛链是一条路径，要断开岛 $a$ 与岛 $b$（$a < b$），等价于在桥 $a$、桥 $a+1$、……、桥 $b-1$ 中拆掉至少一座（桥 $i$ 指岛 $i$ 与岛 $i+1$ 之间的桥）。于是每条请求对应区间 $[a_i, b_i - 1]$，问题转化为经典模型：**用最少的点覆盖所有区间**，即选出最少数量的桥，使每个区间里都至少有一座被选中的桥。

贪心做法：把所有区间按右端点 $b_i - 1$ 从小到大排序，依次扫描。维护上一个选中的点 $cur$（初始为 $-1$），对当前区间 $[a, b-1]$：

- 若 $cur \ge a$，说明上一个选中的桥已经落在该区间内，直接跳过；
- 否则必须新选一座桥。选择该区间**最右端**的桥 $b-1$，这样它向右延伸得最远，能覆盖尽可能多的后续区间。

「选最右端点」的正确性是标准的区间覆盖贪心：任何最优解中第一个被覆盖的区间的选中点都可以向右挪到该区间右端点，不会使任何原本被覆盖的区间失效，因此贪心解不劣于最优解。

## 复杂度

- 时间复杂度：$O(M \log M)$
- 空间复杂度：$O(M)$

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

```cangjie
import std.env.*
import std.convert.*
import std.sort.*

main() {
    let reader = getStdIn()
    let nm = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let m = nm[1]
    let reqs = Array<Array<Int64>>(m, { _ => Array<Int64>(0, { _ => 0 }) })
    for (i in 0..m) {
        reqs[i] = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    }
    sort(reqs, key: { r: Array<Int64> => r[1] })
    var ans: Int64 = 0
    var cur: Int64 = -1
    for (r in reqs) {
        if (cur < r[0]) {
            ans += 1
            cur = r[1] - 1
        }
    }
    println(ans)
}
```

</details>
