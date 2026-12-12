---
oj: dmy
pid: '616'
title: 成对变号
difficulty: 普及-
tags:
  - 贪心
timeLimit: 1s
memoryLimit: 512m
---

> 数据规模：$1 \le t \le 1000$，$2 \le n \le 2 \times 10^5$，$-10^9 \le a_i \le 10^9$，$\sum n \le 2 \times 10^5$。

## 思路

每次操作把相邻两张卡片 $a_i, a_{i+1}$ 同时变号。把「变号」看成在符号上乘 $-1$，则可达的符号翻转集合恰好是所有**偶数大小**的下标集合：任意偶数个子集都可以通过若干次相邻操作实现（要翻转 $i$ 处符号，就把翻转沿相邻对一路「传」到另一个待翻转位置，两个端点一起变号，中间位置被翻转两次抵消）。

于是问题只取决于负数个数：

- 负数为偶数个：两两配对全部翻正，答案是 $\sum |a_i|$。
- 负数为奇数个：必然恰好留下一个负数。此时留绝对值最小的那个元素为负最划算；特别地，若序列中有 $0$，可以让 $0$ 承担这次「额外翻转」，答案仍为 $\sum |a_i|$。

两种情况可以统一为：答案是 $\sum |a_i|$ 减去 $2 \times \min |a_i|$（仅当负数个数为奇数时减）。有 $0$ 时 $\min |a_i| = 0$，公式自动成立。

## 复杂度

- 时间复杂度：$O(n)$
- 空间复杂度：$O(n)$（读入数组）

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

```cangjie
import std.env.*
import std.convert.*

func solve(reader: ConsoleReader) {
    reader.readln().getOrThrow()
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    var sum: Int64 = 0
    var negCnt: Int64 = 0
    var minAbs: Int64 = 1000000000000
    for (x in a) {
        let ax = if (x < 0) { -x } else { x }
        sum += ax
        if (x < 0) { negCnt += 1 }
        if (ax < minAbs) { minAbs = ax }
    }
    if (negCnt % 2 == 1) {
        sum -= 2 * minAbs
    }
    println(sum)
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
