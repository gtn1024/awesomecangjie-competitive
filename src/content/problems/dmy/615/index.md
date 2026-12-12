---
oj: dmy
pid: '615'
title: 诗与地狱犬
difficulty: 普及-
tags:
  - 贪心
timeLimit: 2s
memoryLimit: 512m
---

> 数据规模：$1 \le t \le 10^5$，每个字符串非空且只含小写字母，$\sum |s| \le 10^5$。

## 思路

先观察：串中**存在**长度大于 $1$ 的回文子串，当且仅当存在 $s_i = s_{i+1}$（长度 $2$ 的回文）或 $s_i = s_{i+2}$（长度 $3$ 的回文 `a?a`）；更长的回文必然包含这两种之一。于是问题等价于：改动尽量少的字母，使任意两个相同字母的距离都大于 $2$。

换一个角度：**最大化不改动的位置数**。设保留位置集合为 $K$，$K$ 合法当且仅当其中任意两个距离不超过 $2$ 的位置字母不同。被改动位置的字母一定可以补全：每个位置在「距离 $\le 2$」意义下至多与 $4$ 个位置相邻，而字母表有 $26$ 个字母，从左到右给改动位置贪心赋字母时，需要避开至多与它相邻的 $4$ 个已确定字母，必然有解。所以答案 = 串长 $-$ 最大合法保留集合大小。

最大化保留集合用贪心：从左到右扫描，位置 $i$ 只要与已保留的 $i-1$、$i-2$ 位置字母都不冲突就保留，否则只能改动。正确性用交换论证：设 $K$ 是任意合法保留集合，若贪心在 $i$ 处保留了而 $K$ 没有，往 $K$ 中加入 $i$ 至多需要删去一个元素——因为 $i+1$ 与 $i+2$ 距离为 $1$，两个与 $s_i$ 同字母的位置不可能同时在 $K$ 中，所以加入 $i$ 冲突的至多一个；若贪心在 $i$ 处跳过，说明已保留的 $i-1$ 或 $i-2$ 与 $s_i$ 同字母，$K$ 中对应位置也不能与 $i$ 共存。逐步把 $K$ 改造成与贪心一致且不减小规模，故贪心不劣于任何合法集合，即最优。

实现上只需记录最近两个被保留位置的字母与下标。

## 复杂度

- 时间复杂度：$O(\sum |s|)$
- 空间复杂度：$O(1)$（除输入外）

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

```cangjie
import std.env.*
import std.convert.*

func solve(s: Array<Rune>) {
    let n = s.size
    var cnt: Int64 = 0
    var idx1: Int64 = -10
    var idx2: Int64 = -10
    var ch1: Int64 = -1
    var ch2: Int64 = -1
    for (i in 0..n) {
        let c = Int64(UInt32(s[i])) - 97
        if ((i - idx1 <= 2 && c == ch1) || (i - idx2 <= 2 && c == ch2)) {
            cnt += 1
        } else {
            idx2 = idx1
            ch2 = ch1
            idx1 = i
            ch1 = c
        }
    }
    println(cnt)
}

main() {
    let reader = getStdIn()
    let t = Int64.parse(reader.readln().getOrThrow())
    for (_ in 0..t) {
        let line = reader.readln().getOrThrow()
        var s = line.toRuneArray()
        solve(s)
    }
}
```

</details>
