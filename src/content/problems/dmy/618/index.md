---
oj: dmy
pid: '618'
title: '[R86A]打点计时器'
difficulty: 入门
tags:
  - 模拟
timeLimit: 1s
memoryLimit: 512m
---

> 对于 $100\%$ 的数据，$1\leq n\leq 100$。

## 思路

纸带上的序列由 `.**` 无限重复拼接而成，是一个以 $3$ 为周期的字符串：第 $i$ 个字符（从 $0$ 开始计数）当 $i\bmod 3=0$ 时为 `.`，否则为 `*`。

直接按位置逐一判断并拼接到 `StringBuilder`，最后一次性输出即可。

## 复杂度

时间复杂度 $O(n)$，空间复杂度 $O(n)$（输出本身的长度）。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

```cangjie
import std.convert.*

main() {
    let n = Int64.parse(readln())
    let sb = StringBuilder()
    for (i in 0..n) {
        if (i % 3 == 0) {
            sb.append(".")
        } else {
            sb.append("*")
        }
    }
    println(sb.toString())
}
```

</details>
