---
oj: dmy
pid: '613'
title: 史莱姆工坊
difficulty: 普及-
tags:
  - 贪心
timeLimit: 2s
memoryLimit: 512m
---

> 数据规模：$1 \le N \le 10^5$，$1 \le S_i, C_i \le 10^9$，$S_i$ 互不相同。

## 思路

合并规则是「两只大小 $s$ 合成一只大小 $2s$」，所以大小之间只会沿 $s, 2s, 4s, \dots$ 这条链传递。把每个 $S_i$ 写成 $S_i = o \cdot 2^k$（$o$ 为奇数），那么一次合并永远在同一个奇数部分 $o$ 的链内进行，不同 $o$ 的链互不影响，可以分组独立处理。

在一条链上从小到大扫：设当前处理到大小 $o \cdot 2^k$，手上有该大小的初始数量加上低位传来的进位 $x$，则留下 $x \bmod 2$ 只（无法再继续合并），把 $\lfloor x/2 \rfloor$ 只进位到 $2^{k+1}$ 层。这本质上就是二进制加法：数量 $x$ 的二进制每一位对应一只最终剩下的史莱姆。

还有一个细节：同一条链上相邻两个初始大小的 $k$ 可能不连续。若上一个处理到 $k$ 层、下一个是 $k'$ 层（$k' > k+1$），进位 $x$ 会穿过中间的空层：第 $k+1, \dots, k'-1$ 层分别留下 $x$ 的第 $0 \sim k'-k-2$ 位（用 `popcount` 累加答案），到达 $k'$ 层的数量是 $x \mathbin{\text{>>}} (k'-k-1)$，再继续与初始数量合并。

把 $(S_i, C_i)$ 按 $(o, k)$ 排序后一趟扫描即可。换组或扫描结束时，剩余进位按 `popcount` 全部计入答案。

## 复杂度

- 时间复杂度：$O(N \log N)$（排序）
- 空间复杂度：$O(N)$

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

```cangjie
import std.sort.*
import std.convert.*
import std.env.*

func popcount(x: Int64): Int64 {
    var v = x
    var r: Int64 = 0
    while (v > 0) {
        r += v & 1
        v >>= 1
    }
    return r
}

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let nn = n
    let ss = Array<Int64>(nn, { _ => 0 })
    let cs = Array<Int64>(nn, { _ => 0 })
    let keys = Array<Int64>(nn, { _ => 0 })
    for (i in 0..nn) {
        let parts = reader.readln().getOrThrow().split(" ", removeEmpty: true)
        let s = Int64.parse(parts[0])
        let c = Int64.parse(parts[1])
        var odd = s
        var k: Int64 = 0
        while (odd % 2 == 0) {
            odd /= 2
            k += 1
        }
        ss[i] = odd
        cs[i] = c
        keys[i] = k
    }
    let idx = Array<Int64>(nn, { i => i })
    sort(idx, key: { i => ss[i] * 64 + keys[i] })
    var ans: Int64 = 0
    var carry: Int64 = 0
    var prevOdd: Int64 = -1
    var prevK: Int64 = -1
    for (t in 0..nn) {
        let i = idx[t]
        if (ss[i] != prevOdd) {
            ans += popcount(carry)
            carry = 0
        } else {
            let d = keys[i] - prevK - 1
            if (d > 0) {
                let keep = carry >> d
                ans += popcount(carry) - popcount(keep)
                carry = keep
            }
        }
        let x = cs[i] + carry
        ans += x & 1
        carry = x >> 1
        prevOdd = ss[i]
        prevK = keys[i]
    }
    ans += popcount(carry)
    println(ans)
}
```

</details>
