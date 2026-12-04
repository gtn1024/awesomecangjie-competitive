---
oj: dmy
pid: '621'
title: '[R86D]抽牌'
difficulty: 提高
tags:
  - 动态规划
  - 概率
  - 前缀和
  - 逆元
timeLimit: 500ms
memoryLimit: 512m
---

> 对于 $100\%$ 的数据，$1\le n\le 4000$，$s$ 仅由 `.` 和 `X` 组成。

## 思路

每回合只能从当前剩余牌的最左端或最右端移除，因此剩余牌始终构成原串的一个 **连续区间** $[l,r]$，状态可以用区间表示。

设 $W(l,r)$ 为桌面上只剩区间 $[l,r]$ 时的获胜概率，$m=r-l+1$ 为区间长度。每回合等概率点中 $m$ 张牌中的一张：

- 点中最左端或最右端（$2$ 张，$m=1$ 时为同一张，直接获胜）：分别转移到 $W(l+1,r)$ 和 $W(l,r-1)$；
- 点中内部（严格在两端之间）的 `X`：游戏失败，贡献 $0$；
- 点中内部的 `.`：状态不变，贡献 $W(l,r)$ 自身。

设内部共有 $j$ 张 `.`、$k$ 张 `X`（$j+k=m-2$），则

$$
W(l,r)=\frac{W(l+1,r)+W(l,r-1)+j\cdot W(l,r)}{m}
$$

整理得

$$
W(l,r)=\frac{W(l+1,r)+W(l,r-1)}{m-j}=\frac{W(l+1,r)+W(l,r-1)}{2+k}
$$

即分母只取决于区间 **内部的 `X` 个数**，与 `.` 的位置无关。边界 $W(i,i)=1$（只剩一张牌，必赢）。

用前缀和 $O(1)$ 求任意区间内部的 `X` 个数，按区间长度从小到大递推即可。分母 $2+k\le n+1$，预处理 $1\sim n+1$ 在模 $998244353$ 下的逆元（线性递推 $inv[d]=-\lfloor MOD/d\rfloor\cdot inv[MOD\bmod d]$），除法全部转化为乘逆元。

转移只依赖长度 $m-1$ 的状态，用两个一维数组滚动即可把空间压到 $O(n)$。

## 复杂度

时间 $O(n^2)$，空间 $O(n)$。$n\le 4000$ 时约 $8\times 10^6$ 次转移，非常轻松。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

```cangjie
import std.env.*
import std.convert.*

let MOD: Int64 = 998244353

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let s = reader.readln().getOrThrow()
    let nn = n
    // pre[i] = s[0..i) 中 X 的个数
    let pre = Array<Int64>(nn + 1, { _ => 0 })
    var i: Int64 = 0
    for (ch in s) {
        pre[i + 1] = pre[i] + (if (ch == b'X') { 1 } else { 0 })
        i += 1
    }
    // inv[d] = d 在模 MOD 下的逆元，d 最大为 n+1
    let inv = Array<Int64>(nn + 2, { _ => 0 })
    inv[1] = 1
    var d: Int64 = 2
    while (d <= nn + 1) {
        inv[d] = MOD - MOD / d * inv[MOD % d] % MOD
        d += 1
    }
    var prev = Array<Int64>(nn, { _ => 1 })
    var cur = Array<Int64>(nn, { _ => 0 })
    var len: Int64 = 2
    while (len <= nn) {
        var l: Int64 = 0
        while (l + len <= nn) {
            let r = l + len - 1
            // 内部 X 数 = pre[r] - pre[l+1]，分母 = 2 + 内部 X 数
            let den = 2 + pre[r] - pre[l + 1]
            cur[l] = (prev[l + 1] + prev[l]) % MOD * inv[den] % MOD
            l += 1
        }
        let tmp = prev
        prev = cur
        cur = tmp
        len += 1
    }
    println(prev[0])
}
```

</details>
