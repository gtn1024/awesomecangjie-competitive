---
oj: dmy
pid: '628'
title: '[R87A]书本校验'
difficulty: 普及
tags:
  - 模拟
timeLimit: 1s
memoryLimit: 128m
---

## 题意

给定正整数 $n$，将它的十进制表示从左到右依次编号为第 $1,2,3,\ldots$ 位，求奇数位数字之和减去偶数位数字之和的差。

## 思路

按题意直接模拟：把 $n$ 当作字符串读入，从左到右逐位扫描，按下标奇偶分别累加奇数位与偶数位的数字和，最后输出两者之差即可。也可以不开数组，边读边算。

## 复杂度

时间复杂度 $O(\log n)$，空间复杂度 $O(\log n)$（数字位数）。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

```cangjie
import std.env.*

main() {
    let s = getStdIn().readToEnd().getOrThrow().trimAscii()
    var odd: Int64 = 0
    var even: Int64 = 0
    var i = 0
    while (i < s.size) {
        let d = Int64(s[i]) - 48
        if (i % 2 == 0) {
            odd += d
        } else {
            even += d
        }
        i += 1
    }
    println(odd - even)
}
```

</details>
