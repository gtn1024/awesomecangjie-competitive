---
oj: dmy
pid: '623'
title: '[R86F]跨界值'
difficulty: 提高
tags:
  - 扫描线
  - 线段树
  - 差分
timeLimit: 1s
memoryLimit: 512m
---

> 对于 $100\%$ 的数据，$2\le n\le 2\times 10^5$，$1\le a_i\le n$。

## 思路

### 完整块分解

记 $f_i,g_i$ 为 $a_i$ 这个值的首次、末次出现位置。从左到右做区间扩张：从 $s$ 开始，不断把右端点扩展到已扫描位置的最大 $g$ 值，直到不动，得到 $[s,e]$，称为一个**完整块**。块内的值的出现位置全部落在块内（否则扩张不会停止），因此**每个值完整地属于恰好一个块**，跨块的值不存在。

于是：

- 跨界值为 $0$ 的区间恰好是**连续整块的并**（块是最小完整区间，完整区间与块相交必包含整块）。设块数为 $K$，这类区间共 $\binom{K+1}{2}$ 个，再去掉整个数组 $[1,n]$（区间长度必须小于 $n$）。
- 一般区间 $[l,r]$ 只与两端所在的块「 partial 相交」，中间经过的块要么完整包含（内部值不跨界）、要么不相交。因此**跨界值只可能来自左端块中在 $l$ 之前也出现的值，和右端块中在 $r$ 之后也出现的值**。

答案由三部分相加：

1. 连续整块并：$\binom{K+1}{2}-1$；
2. 每个块**内部**满足条件的区间（跨界值相对块内计算，与全局等价），每块算完减去 $1$（整块本身已在第 1 部分统计）；
3. 跨块区间：对块 $B$ 的每个位置 $l$ 记 $\textit{LC}(l)$ 为「在 $l$ 左侧和 $[l,\text{块尾}]$ 都出现的值数」，对每个位置 $r$ 记 $\textit{RC}(r)$ 为「在 $[\text{块头},r]$ 和 $r$ 右侧都出现的值数」。跨块区间 $[l,r]$（$l,r$ 在不同块）合法当且仅当 $\textit{LC}(l)+\textit{RC}(r)\le 1$。对每个块用差分求出 $\textit{LC}$、$\textit{RC}$ 等于 $0$、$1$ 的位置数（$\textit{LC}(l)=\#\{v:f_v<l\le g_v\}$，对每个值的首末位置做差分即可），再按块做前缀和合并：$\sum_{p<q} A_p(C_q+D_q)+B_pC_q$，其中 $A,B$ 是左端块中 $\textit{LC}=0,1$ 的位置数，$C,D$ 是右端块中 $\textit{RC}=0,1$ 的位置数。这会重复统计「两端恰好是块边界」的区间（即第 1 部分的跨块整块并），减去 $\binom{K}{2}$。

### 块内计数（扫描线 + 线段树）

问题化为：统计块内区间 $[l,r]$，满足 $c(l,r)\le 1$，其中 $c$ 为在 $[l,r]$ 内出现且在块内其余位置也出现的值数。把 $c$ 拆开：

$$c(l,r)=L(l,r)+Q(l,r)$$

- $L(l,r)$：在 $l$ 之前出现过、且在 $[l,r]$ 内出现的值数；
- $Q(l,r)$：首次出现在 $[l,r]$ 内、但末次出现在 $r$ 之后的值数。

令 $\Delta_i=[f_i=i\land g_i>i]-[g_i=i\land f_i<i]$，$S$ 为 $\Delta$ 的前缀和，$X(l,r)$ 为「首现在 $l$ 之前、末现落在 $[l,r]$ 内」的值数，则有

$$Q(l,r)=S(r)-S(l-1)+X(l,r)$$

固定 $r$ 从 $1$ 扫到 $m$，用线段树维护每个 $l$ 当前的 $c(l,r)$（懒标记区间加，节点维护最小值、次小值及其个数，从而查出 $c\le 1$ 的 $l$ 个数）。$r$ 增加 $1$ 时只有三类 $O(1)$ 次区间加更新：

- 全局加 $\Delta_r$（$S(r)$ 项）；
- 若 $r$ 不是值 $a_r$ 的首次出现，对 $l\in(\textit{prev}_r,\,r]$ 加 $1$（$L$ 项，$\textit{prev}_r$ 为上一次出现位置）；
- 若 $r$ 是值 $a_r$ 的末次出现，对 $l\in(f_r,\,r]$ 加 $1$（$X$ 项）。

然后激活位置 $l=r$（初值 $0$，上述更新自然给出 $c(r,r)$），查询一次累加答案。

## 复杂度

时间 $O(n\log n)$，空间 $O(n)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

```cangjie
import std.env.*
import std.convert.*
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

let INF: Int64 = 1 << 60

class Seg {
    var n: Int64 = 0
    var mn1 = Array<Int64>(0, { _ => 0 })
    var mn2 = Array<Int64>(0, { _ => 0 })
    var c1 = Array<Int64>(0, { _ => 0 })
    var c2 = Array<Int64>(0, { _ => 0 })
    var lz = Array<Int64>(0, { _ => 0 })

    init(size: Int64) {
        n = size
        mn1 = Array<Int64>(4 * size + 4, { _ => 0 })
        mn2 = Array<Int64>(4 * size + 4, { _ => 0 })
        c1 = Array<Int64>(4 * size + 4, { _ => 0 })
        c2 = Array<Int64>(4 * size + 4, { _ => 0 })
        lz = Array<Int64>(4 * size + 4, { _ => 0 })
        build(1, 1, n)
    }

    func pull(idx: Int64) {
        let l = idx * 2
        let r = idx * 2 + 1
        let m1 = min(mn1[l], mn1[r])
        var cc1: Int64 = 0
        if (mn1[l] == m1) { cc1 += c1[l] }
        if (mn1[r] == m1) { cc1 += c1[r] }
        var m2 = INF
        if (mn1[l] > m1 && mn1[l] < m2) { m2 = mn1[l] }
        if (mn1[r] > m1 && mn1[r] < m2) { m2 = mn1[r] }
        if (mn2[l] < m2) { m2 = mn2[l] }
        if (mn2[r] < m2) { m2 = mn2[r] }
        var cc2: Int64 = 0
        if (m2 < INF) {
            if (mn1[l] == m2) { cc2 += c1[l] }
            if (mn2[l] == m2) { cc2 += c2[l] }
            if (mn1[r] == m2) { cc2 += c1[r] }
            if (mn2[r] == m2) { cc2 += c2[r] }
        }
        mn1[idx] = m1
        c1[idx] = cc1
        mn2[idx] = m2
        c2[idx] = cc2
    }

    func apply(idx: Int64, v: Int64) {
        mn1[idx] += v
        mn2[idx] += v
        lz[idx] += v
    }

    func push(idx: Int64) {
        if (lz[idx] != 0) {
            apply(idx * 2, lz[idx])
            apply(idx * 2 + 1, lz[idx])
            lz[idx] = 0
        }
    }

    func build(idx: Int64, l: Int64, r: Int64): Unit {
        if (l == r) {
            mn1[idx] = INF
            c1[idx] = 1
            mn2[idx] = INF
            c2[idx] = 0
            return
        }
        let mid = (l + r) / 2
        build(idx * 2, l, mid)
        build(idx * 2 + 1, mid + 1, r)
        pull(idx)
    }

    func set(idx: Int64, l: Int64, r: Int64, pos: Int64, v: Int64): Unit {
        if (l == r) {
            mn1[idx] = v
            c1[idx] = 1
            mn2[idx] = INF
            c2[idx] = 0
            return
        }
        push(idx)
        let mid = (l + r) / 2
        if (pos <= mid) {
            set(idx * 2, l, mid, pos, v)
        } else {
            set(idx * 2 + 1, mid + 1, r, pos, v)
        }
        pull(idx)
    }

    func add(idx: Int64, l: Int64, r: Int64, ql: Int64, qr: Int64, v: Int64): Unit {
        if (ql > qr) { return }
        if (ql <= l && r <= qr) {
            apply(idx, v)
            return
        }
        push(idx)
        let mid = (l + r) / 2
        if (ql <= mid) { add(idx * 2, l, mid, ql, qr, v) }
        if (qr > mid) { add(idx * 2 + 1, mid + 1, r, ql, qr, v) }
        pull(idx)
    }

    func countLe1(): Int64 {
        if (mn1[1] > 1) { return 0 }
        if (mn1[1] == 1) { return c1[1] }
        var res = c1[1]
        if (mn2[1] == 1) { res += c2[1] }
        return res
    }
}

main() {
    gdata = getStdIn().readToEnd().getOrThrow().toArray()
    let n = nextInt()
    let a = Array<Int64>(n + 1, { _ => 0 })
    for (i in 1..=n) { a[i] = nextInt() }
    let f = Array<Int64>(n + 1, { _ => 0 })
    let g = Array<Int64>(n + 1, { _ => 0 })
    let prv = Array<Int64>(n + 1, { _ => 0 })
    let firstPos = Array<Int64>(n + 1, { _ => 0 })
    let lastPos = Array<Int64>(n + 1, { _ => 0 })
    for (i in 1..=n) {
        let v = a[i]
        if (firstPos[v] == 0) { firstPos[v] = i }
        prv[i] = lastPos[v]
        lastPos[v] = i
    }
    for (i in 1..=n) {
        f[i] = firstPos[a[i]]
        g[i] = lastPos[a[i]]
    }
    // 完整块分解：值不会跨块
    let bs = ArrayList<Int64>()
    let be = ArrayList<Int64>()
    var s: Int64 = 1
    while (s <= n) {
        var e = s
        var cur = g[s]
        while (e < cur) {
            e += 1
            if (g[e] > cur) { cur = g[e] }
        }
        bs.add(s)
        be.add(e)
        s = e + 1
    }
    let k = bs.size
    // (a) 块的连续并（c=0 区间），去掉整个数组
    var ans: Int64 = k * (k + 1) / 2 - 1
    let arrA = Array<Int64>(k, { _ => 0 })
    let arrB = Array<Int64>(k, { _ => 0 })
    let arrC = Array<Int64>(k, { _ => 0 })
    let arrD = Array<Int64>(k, { _ => 0 })
    for (bi in 0..k) {
        let st = bs[bi]
        let en = be[bi]
        let m = en - st + 1
        // (b) 块内 c<=1 的区间数（扫描线 + 线段树），最后去掉整块本身
        let seg = Seg(m)
        var good: Int64 = 0
        for (r in 1..=m) {
            let p = st + r - 1
            seg.set(1, 1, m, r, 0)
            var d: Int64 = 0
            if (f[p] == p && g[p] > p) { d += 1 }
            if (g[p] == p && f[p] < p) { d -= 1 }
            if (d != 0) { seg.add(1, 1, m, 1, r, d) }
            if (prv[p] >= 1) { seg.add(1, 1, m, prv[p] - st + 2, r, 1) }
            if (g[p] == p) { seg.add(1, 1, m, f[p] - st + 2, r, 1) }
            good += seg.countLe1()
        }
        ans += good - 1
        // 每个位置向左/向右看时的跨界值个数（按值差分）
        let diffL = Array<Int64>(m + 2, { _ => 0 })
        let diffR = Array<Int64>(m + 2, { _ => 0 })
        for (p in st..=en) {
            if (f[p] == p) {
                let fl = f[p] - st + 1
                let gl = g[p] - st + 1
                if (fl + 1 <= gl) {
                    diffL[fl + 1] += 1
                    diffL[gl + 1] -= 1
                }
                if (fl <= gl - 1) {
                    diffR[fl] += 1
                    diffR[gl] -= 1
                }
            }
        }
        var curL: Int64 = 0
        var curR: Int64 = 0
        for (i in 1..=m) {
            curL += diffL[i]
            curR += diffR[i]
            if (curL == 0) { arrA[bi] += 1 }
            if (curL == 1) { arrB[bi] += 1 }
            if (curR == 0) { arrC[bi] += 1 }
            if (curR == 1) { arrD[bi] += 1 }
        }
    }
    // (c) 跨块区间：左端块贡献 LC，右端块贡献 RC，要求 LC+RC<=1
    var span: Int64 = 0
    var preA: Int64 = 0
    var preB: Int64 = 0
    for (bi in 0..k) {
        span += (arrC[bi] + arrD[bi]) * preA + arrC[bi] * preB
        preA += arrA[bi]
        preB += arrB[bi]
    }
    ans += span - k * (k - 1) / 2
    println(ans)
}
```

</details>
