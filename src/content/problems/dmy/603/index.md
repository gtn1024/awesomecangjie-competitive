---
oj: dmy
pid: '603'
title: '长高的花圃'
difficulty: 普及
tags:
  - 贪心
  - 差分
timeLimit: 1s
memoryLimit: 512m
---

> 数据规模：$1 \le N \le 100$，$0 \le h_i \le 100$。

## 思路

每次浇水会让一段连续区间的高度同时 $+1$。从差分的角度看，一次浇水相当于在区间左端让差分 $+1$、在区间右端之后让差分 $-1$。设 $h_0 = 0$，第 $i$ 朵花的最终高度 $h_i$ 等于「覆盖它的浇水次数之和」，因此覆盖第 $i$ 朵花的浇水次数必须比覆盖第 $i-1$ 朵的恰好多出 $h_i - h_{i-1}$（当 $h_i > h_{i-1}$ 时）。

也就是说，每当高度相对前一个位置 **上升** $d$，就必须新开始 $d$ 次浇水（这些浇水区间的左端点落在 $i$）；而高度下降时，让多余的浇水区间自然结束即可，不需要任何额外操作。

因此最少浇水次数为

$$
h_1 + \sum_{i=2}^{N} \max(0,\ h_i - h_{i-1})
$$

这个下界可以达到：对每个高度上升的位置，从该处开始新的浇水区间，并在高度下降处结束对应数量的区间（类似括号匹配，高度堆叠成「直方图」，每次浇水就是直方图里的一层水平线段）。所以它就是答案。

## 复杂度

时间复杂度 $O(N)$，空间复杂度 $O(N)$（读入数组；也可以边读边算做到 $O(1)$）。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

```cangjie
import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let h = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    var ans: Int64 = 0
    var prev: Int64 = 0
    for (i in 0..n) {
        if (h[i] > prev) {
            ans += h[i] - prev
        }
        prev = h[i]
    }
    println(ans)
}
```

</details>
