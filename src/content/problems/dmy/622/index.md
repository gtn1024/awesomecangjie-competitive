---
oj: dmy
pid: '622'
title: '[R86E]路灯'
difficulty: 普及
tags:
  - 扫描线
  - 排序
timeLimit: 1s
memoryLimit: 512m
---

> 对于 $100\%$ 的数据，$1\le n\le 2\times 10^5$，$1\le M\le 10^9$，$1\le x_i,y_i\le M$。

## 思路

一盏路灯 $(x_i,y_i)$ 不合法，当且仅当它落在两条线的「左下」或「右上」象限，即 $x_i\le X$ 且 $y_i\le Y$，或者 $x_i>X$ 且 $y_i>Y$。因此 $(X,Y)$ 合法等价于：

- 左下区域没有路灯：$Y$ 小于所有 $x_i\le X$ 的路灯的 $y_i$；
- 右上区域没有路灯：$Y$ 不小于所有 $x_i>X$ 的路灯的 $y_i$。

对固定的 $X$，记

- $\textit{minL}(X)$ 为所有 $x_i\le X$ 的路灯的最小 $y$（没有时视为 $M+1$）；
- $\textit{maxR}(X)$ 为所有 $x_i>X$ 的路灯的最大 $y$（没有时视为 $0$）。

则合法的 $Y$ 恰好是 $\textit{maxR}(X)\le Y\le \textit{minL}(X)-1$，共 $\max(0,\ \textit{minL}(X)-\textit{maxR}(X))$ 个。

$M$ 高达 $10^9$，不能逐一枚举 $X$，但 $\textit{minL}$ 和 $\textit{maxR}$ 都只在 $X$ 经过某个路灯的横坐标时才变化，是分段常值函数。把路灯按 $x$ 排序后扫描：相邻两段不同横坐标之间二者不变，该段内每个 $X$ 的贡献相同，乘上段长累加即可。

实现上把 $(x_i,y_i)$ 编码成单个整数 $x_i(M+1)+y_i$ 排序；预处理后缀最大值数组得到每个位置右侧的最大 $y$（即 $\textit{maxR}$），扫描时维护左侧最小 $y$（即 $\textit{minL}$）。答案最大约 $(M+1)^2\approx 10^{18}$，用 64 位整数恰好放得下。

## 复杂度

时间 $O(n\log n)$（瓶颈在排序），空间 $O(n)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

```cangjie
import std.env.*
import std.convert.*
import std.sort.*

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = first[0]
    let m = first[1]
    var keys = Array<Int64>(n, { _ => 0 })
    for (i in 0..n) {
        let line = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        keys[i] = line[0] * (m + 1) + line[1]
    }
    sort(keys)

    // sufMax[i]：排序后第 i 个及之后路灯中 y 的最大值，即右侧（xi > X）的最大 y
    var sufMax = Array<Int64>(n, { _ => 0 })
    var cur: Int64 = 0
    var t = n - 1
    while (t >= 0) {
        if (keys[t] % (m + 1) > cur) {
            cur = keys[t] % (m + 1)
        }
        sufMax[t] = cur
        t -= 1
    }

    // minL：左侧（xi <= X）路灯的最小 y，没有时视为 m+1
    // maxR：右侧（xi > X）路灯的最大 y，没有时视为 0
    var minL: Int64 = m + 1
    var ans: Int64 = 0
    var prevX: Int64 = 0
    var i: Int64 = 0
    while (i < n) {
        let curX = keys[i] / (m + 1)
        let maxR = sufMax[i]
        // X 在 [prevX, curX-1] 时 minL / maxR 不变
        let cnt = minL - maxR
        if (cnt > 0) {
            ans += cnt * (curX - prevX)
        }
        var j = i
        while (j < n && keys[j] / (m + 1) == curX) {
            if (keys[j] % (m + 1) < minL) {
                minL = keys[j] % (m + 1)
            }
            j += 1
        }
        i = j
        prevX = curX
    }
    // 最后一段 X 在 [prevX, m]，右侧无点，maxR 视为 0
    let cnt = minL
    if (cnt > 0) {
        ans += cnt * (m - prevX + 1)
    }
    println(ans)
}
```

</details>
