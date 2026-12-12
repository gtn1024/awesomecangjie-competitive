---
oj: dmy
pid: '626'
title: 拿牌
difficulty: 提高
tags:
  - 博弈论
  - 单调栈
  - 稀疏表
timeLimit: 2s
memoryLimit: 512m
---

> 对于 $100\%$ 的数据，$1\le n,q\le 2\times 10^5$，$a$ 是 $1,2,\ldots,n$ 的排列。

## 思路

对一个牌堆区间 $[l,r]$，设其最大值位置为 $m$。由于排列中的数互不相同，操作一旦遇到 $a_m$ 就一定会停下，因此最大值可以看作左右两端各自争夺过程中不能越过的「墙」。

定义：

- $L(i)$ 为 $i$ 右侧第一个满足 $a_j>a_i$ 的位置；
- $R(i)$ 为 $i$ 左侧第一个满足 $a_j>a_i$ 的位置。

从 $l$ 沿 $L$ 不断跳跃，最终恰好到达 $m$；从 $r$ 沿 $R$ 跳跃也恰好到达 $m$。记两条链的长度分别为 $dl$、$dr$。

在最大值被推到端点之前，一次操作只会把某一侧的端点替换成该侧链上的下一个位置。把某侧链走完，就相当于把最大值端点交给对手；若当前区间本身就有最大值在端点，则当前玩家可以一次拿走所有牌。

因此：

- 若 $dl=0$ 或 $dr=0$，最大值一开始就在某一端，先手必胜；
- 否则，先后手都希望由对方先走完某条链。通过奇偶配对可知，$dl$ 与 $dr$ **奇偶性相同**时是必败态，奇偶性不同则是必胜态。

综上，先手获胜当且仅当

$$
dl=0\ \lor\ dr=0\ \lor\ dl\not\equiv dr\pmod 2.
$$

$L$、$R$ 用单调栈在 $O(n)$ 内求出；跳跃链的深度按牌面从大到小递推即可。区间最大值位置用稀疏表查询。

## 复杂度

- 时间复杂度：$O((n+q)\log n)$
- 空间复杂度：$O(n\log n)$

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

```cangjie
import std.env.*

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
    let q = nextInt()
    let a = Array<Int64>(n, { i => nextInt() })

    let logs = Array<Int64>(n + 1, { _ => 0 })
    for (i in 2..=n) {
        logs[i] = logs[i / 2] + 1
    }

    let logN = Int64(logs[n]) + 1
    let st = Array<Array<Int64>>(logN, { _ => Array<Int64>(n, { _ => 0 }) })
    for (i in 0..n) {
        st[0][i] = i
    }
    for (k in 1..logN) {
        let len = Int64(1) << k
        var i: Int64 = 0
        while (i + len <= n) {
            let x = st[k - 1][i]
            let y = st[k - 1][i + (Int64(1) << (k - 1))]
            st[k][i] = if (a[x] >= a[y]) { x } else { y }
            i += 1
        }
    }

    let ngr = Array<Int64>(n, { _ => n })
    var stack = Array<Int64>(n, { _ => 0 })
    var top: Int64 = 0
    for (i in 0..n) {
        while (top > 0 && a[i] > a[stack[top - 1]]) {
            top -= 1
            ngr[stack[top]] = i
        }
        stack[top] = i
        top += 1
    }

    let ngl = Array<Int64>(n, { _ => -1 })
    top = 0
    var i = n - 1
    while (i >= 0) {
        while (top > 0 && a[i] > a[stack[top - 1]]) {
            top -= 1
            ngl[stack[top]] = i
        }
        stack[top] = i
        top += 1
        i -= 1
    }

    let posOf = Array<Int64>(n + 1, { _ => 0 })
    for (i in 0..n) {
        posOf[a[i]] = i
    }

    let depL = Array<Int64>(n, { _ => 0 })
    let depR = Array<Int64>(n, { _ => 0 })
    var v = n
    while (v >= 1) {
        let p = posOf[v]
        if (ngr[p] < n) {
            depL[p] = depL[ngr[p]] + 1
        }
        if (ngl[p] >= 0) {
            depR[p] = depR[ngl[p]] + 1
        }
        v -= 1
    }

    for (_ in 0..q) {
        let l = nextInt() - 1
        let r = nextInt() - 1
        let len = r - l + 1
        let k = logs[len]
        let step = Int64(1) << k
        let x = st[k][l]
        let y = st[k][r - step + 1]
        let m = if (a[x] >= a[y]) { x } else { y }

        let dl = depL[l] - depL[m]
        let dr = depR[r] - depR[m]
        if (dl == 0 || dr == 0 || dl % 2 != dr % 2) {
            println("First")
        } else {
            println("Second")
        }
    }
}
```

</details>
