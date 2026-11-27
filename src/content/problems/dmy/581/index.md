---
oj: dmy
pid: '581'
title: '[R85E]交换'
difficulty: 提高
tags:
  - 模拟
  - 排序
  - 组合计数
timeLimit: 1s
memoryLimit: 512m
---

> 对于 $100\%$ 的数据，$2 \le n \le 2 \times 10^5$，$1 \le m \le 2 \times 10^5$，且对每次交换均有 $1 \le a_t < b_t \le n$。

## 思路

设 $f_t(x)$ 为棋子 $x$ 在执行完前 $t$ 次交换后所在的位置（$f_0(x)=x$），$f_m(x)$ 就是题目所说的终点。

考虑跳过区间 $[l,r]$，记 $i=l-1$。棋子 $x$ 在前 $i$ 次交换后位于 $f_i(x)$，跳过后从第 $r+1$ 次交换继续执行。把「对位置施加第 $r+1\sim m$ 次交换」看成一个映射 $h_r$，它是一个双射（若干对换的复合），且对任意棋子都满足 $h_r(f_r(x))=f_m(x)$。于是

$$
\text{棋子 }x\text{ 停在终点}\iff h_r(f_i(x))=f_m(x)=h_r(f_r(x))\iff f_i(x)=f_r(x)
$$

最后一步用了 $h_r$ 是单射。也就是说，**跳过 $[l,r]$ 对棋子 $x$ 合法，当且仅当棋子 $x$ 在时刻 $i=l-1$ 与时刻 $r$ 处于同一位置**。

因此若设 $c_v$ 为棋子 $x$ 在时刻 $0\sim m$ 中处于位置 $v$ 的总时刻数，则

$$
\text{ans}(x)=\sum_{v}\binom{c_v}{2}
$$

即「同一位置上的时刻两两配对」的数量，每对 $(i,r)$（$i<r$）对应唯一区间 $[i+1,r]$。

直接逐时刻模拟每个棋子的轨迹是 $O(nm)$ 的，但棋子只在被交换的时刻移动，轨迹可以压缩成若干段**连续停留区间**（段）：每次交换恰好为其中两枚棋子各结束一段、开启一段，加上每枚棋子的最后一段，总段数恰好为 $n+2m$。按顺序模拟 $m$ 次交换，用 $\textit{who}[p]$ 维护位置 $p$ 上的棋子，每次交换为被换动的两枚棋子各记录一段（位置，长度）。

最后把全部段按（棋子，位置）分组（将两个编号打包成一个整数排序即可），同组的段长之和就是 $c_v$，累加 $\binom{c_v}{2}$ 得到答案。

## 复杂度

模拟交换 $O(m)$，排序与分组 $O((n+m)\log(n+m))$，总复杂度 $O((n+m)\log(n+m))$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

```cangjie
import std.env.*
import std.sort.*

var gdata = Array<Byte>(0, { _ => 0 })
var gpos: Int64 = 0

func nextInt(): Int64 {
    while (gpos < gdata.size && Int64(gdata[gpos]) <= 32) {
        gpos += 1
    }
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
    let m = nextInt()
    let who = Array<Int64>(n + 1, { i => i })
    let curPos = Array<Int64>(n + 1, { i => i })
    let curStart = Array<Int64>(n + 1, { _ => 0 })
    let total = 2 * m + n
    let keys = Array<Int64>(total, { _ => 0 })
    var idx = 0
    let mask = 262143
    var t = 1
    while (t <= m) {
        let a = nextInt()
        let b = nextInt()
        let x = who[a]
        let y = who[b]
        keys[idx] = ((x * (n + 1) + curPos[x]) << 18) + (t - curStart[x])
        idx += 1
        curPos[x] = b
        curStart[x] = t
        keys[idx] = ((y * (n + 1) + curPos[y]) << 18) + (t - curStart[y])
        idx += 1
        curPos[y] = a
        curStart[y] = t
        who[a] = y
        who[b] = x
        t += 1
    }
    var x = 1
    while (x <= n) {
        keys[idx] = ((x * (n + 1) + curPos[x]) << 18) + (m - curStart[x] + 1)
        idx += 1
        x += 1
    }
    sort(keys)
    let ans = Array<Int64>(n + 1, { _ => 0 })
    var i = 0
    while (i < total) {
        let pk = keys[i] >> 18
        var c = 0
        while (i < total && (keys[i] >> 18) == pk) {
            c += keys[i] & mask
            i += 1
        }
        let piece = pk / (n + 1)
        ans[piece] += c * (c - 1) / 2
    }
    x = 1
    while (x <= n) {
        if (x > 1) {
            print(" ")
        }
        print(ans[x])
        x += 1
    }
    println("")
}
```

</details>
