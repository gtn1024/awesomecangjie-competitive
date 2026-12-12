---
oj: dmy
pid: '630'
title: '[R87D]字符串修改'
difficulty: 提高
tags:
  - 字符串
  - 模拟
timeLimit: 1s
memoryLimit: 512m
---

> 对于 $100\%$ 的数据，$2\le n\le 5\times 10^5$ 且 $n$ 为偶数，$1\le q\le 5\times 10^5$。

## 思路

把字符串按下标奇偶拆成两个长度为 $m=n/2$ 的序列：**奇数位序列** $B$（下标 $1,3,\ldots,n-1$ 的字符）和**偶数位序列** $C$（下标 $2,4,\ldots,n$ 的字符），原串即两者交错 $B_0C_0B_1C_1\cdots$。

每个操作对这两个序列的影响：

- **操作 `2 x`**：$B$ 在自身内循环右移 $x$ 位，只改 $B$ 的偏移。
- **操作 `3 x`**：同理，只改 $C$ 的偏移。
- **操作 `1 x`**：整体循环右移。$x$ 为偶数时两个序列各自在自身内右移 $x/2$ 位；**$x$ 为奇数时**，下标 $2i$ 处的字符来自原来的偶数下标 $2i-x$（模 $n$ 后仍为奇偶互换的另一类），即新的奇数位序列是旧的 $C$ 循环右移 $(x+1)/2$ 位、新的偶数位序列是旧的 $B$ 循环右移 $(x-1)/2$ 位——等价于**交换两个数组**并各加一个偏移。

于是维护两个偏移量 $b_{\mathrm{off}},c_{\mathrm{off}}$（逻辑上 $B[i]$ 存在 $B[(i-b_{\mathrm{off}})\bmod m]$），操作 `2`/`3` 是 $O(1)$ 的偏移加法，操作 `1` 奇数时交换数组引用再更新偏移，也是 $O(1)$；询问时下标 $x$ 为奇数取 $B[(x-1)/2]$ 处的逻辑字符，偶数取 $C[(x-2)/2]$ 处的逻辑字符。注意位移量先对 $n$（或 $m$）取模，避免溢出。

所有下标运算在模 $m$ 意义下进行，保证偏移始终落在 $[0,m)$ 内。

## 复杂度

- 时间复杂度：$O(n+q)$。
- 空间复杂度：$O(n)$。

## 仓颉实现

输入规模达 $5\times 10^5$ 行，使用快读（一次性读入全部输入后手动扫描字节）。

<details>
<summary>查看仓颉实现</summary>

```cangjie
import std.env.*
import std.convert.*

var gdata = Array<Byte>(0, { _ => 0 })
var gpos: Int64 = 0

func nextInt(): Int64 {
    while (gpos < gdata.size && Int64(gdata[gpos]) <= 32) { gpos += 1 }
    var x: Int64 = 0
    while (gpos < gdata.size && Int64(gdata[gpos]) > 32) {
        x = x * 10 + Int64(gdata[gpos]) - 48
        gpos += 1
    }
    return x
}

main() {
    gdata = getStdIn().readToEnd().getOrThrow().toArray()
    let n = nextInt()
    let q = nextInt()
    let m = n / 2
    while (gpos < gdata.size && Int64(gdata[gpos]) <= 32) { gpos += 1 }
    var B = Array<Byte>(m, { _ => 0 })
    var C = Array<Byte>(m, { _ => 0 })
    for (i in 0..m) {
        B[i] = gdata[gpos]
        gpos += 1
        C[i] = gdata[gpos]
        gpos += 1
    }
    var boff: Int64 = 0
    var coff: Int64 = 0
    let out = StringBuilder()
    for (_ in 0..q) {
        let t = nextInt()
        let x = nextInt()
        if (t == 1) {
            let xx = x % n
            if (xx % 2 == 0) {
                let k = (xx / 2) % m
                boff = (boff + k) % m
                coff = (coff + k) % m
            } else {
                let nb = (coff + (xx + 1) / 2) % m
                let nc = (boff + (xx - 1) / 2) % m
                boff = nb
                coff = nc
                let tmp = B
                B = C
                C = tmp
            }
        } else if (t == 2) {
            boff = (boff + x) % m
        } else if (t == 3) {
            coff = (coff + x) % m
        } else {
            if (x % 2 == 1) {
                let p = ((x - 1) / 2 - boff + m) % m
                out.append(Rune(B[p]))
                out.append("\n")
            } else {
                let p = ((x - 2) / 2 - coff + m) % m
                out.append(Rune(C[p]))
                out.append("\n")
            }
        }
    }
    println(out.toString())
}
```

</details>
