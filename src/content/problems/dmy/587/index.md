---
oj: dmy
pid: "587"
title: 翻找编号卡
difficulty: 入门
tags:
  - 二分
timeLimit: 2s
memoryLimit: 512MB
---

## 数据规模

$1 \le N, Q \le 2 \times 10^5$，$1 \le A_i, X \le N$，$1 \le L \le R \le N$。

## 思路

每次询问要求统计区间 $[L, R]$ 内等于 $X$ 的元素个数。如果直接扫一遍区间，单次询问 $O(N)$，总复杂度 $O(NQ)$，无法接受。

注意到答案只与数值 $X$ 出现的位置有关。把每个数值出现的位置分别记录下来：由于读入时按下标 $1 \sim N$ 的顺序处理，每个数值对应的位置列表天然是升序的。

对于询问 $(L, R, X)$，设 $X$ 出现的位置列表为 $P$，则答案就是 $P$ 中落在 $[L, R]$ 内的元素个数，可以用两次二分求出：

$$
\mathrm{lowerBound}(P, R + 1) - \mathrm{lowerBound}(P, L)
$$

其中 $\mathrm{lowerBound}(P, x)$ 表示 $P$ 中第一个不小于 $x$ 的下标。

由于 $N, Q$ 达到 $2 \times 10^5$，读入量约 $8 \times 10^5$ 个整数，这里使用读入全部内容后按字节扫描的快读，避免逐行解析的开销。

## 复杂度

预处理 $O(N)$，每次询问 $O(\log N)$，总复杂度 $O(N + Q \log N)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

```cangjie
import std.env.*
import std.collection.*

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

// 在升序 ArrayList 中找第一个 >= x 的下标
func lowerBoundList(a: ArrayList<Int64>, x: Int64): Int64 {
    var lo: Int64 = 0
    var hi: Int64 = a.size
    while (lo < hi) {
        let mid = (lo + hi) / 2
        if (a[mid] < x) {
            lo = mid + 1
        } else {
            hi = mid
        }
    }
    return lo
}

main() {
    gdata = getStdIn().readToEnd().getOrThrow().toArray()
    let n = nextInt()
    let pos = ArrayList<ArrayList<Int64>>(n + 1)
    for (i in 0..=n) {
        pos.add(ArrayList<Int64>())
    }
    for (i in 1..=n) {
        let v = nextInt()
        pos[v].add(i)
    }
    let q = nextInt()
    for (_ in 0..q) {
        let l = nextInt()
        let r = nextInt()
        let x = nextInt()
        let a = pos[x]
        let cnt = lowerBoundList(a, r + 1) - lowerBoundList(a, l)
        println(cnt)
    }
}
```

</details>
