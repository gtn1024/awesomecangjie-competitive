---
oj: dmy
pid: '580'
title: '[R85F]峰'
difficulty: 提高
tags:
  - DP
  - 树状数组
  - 计数
timeLimit: 1s
memoryLimit: 512m
---

> 对于 $100\%$ 的数据，$1\le n\le 2\times 10^5$，$1\le a_i\le 10^9$。

## 思路

直接对 $2^n$ 个子序列求峰数之和不可行，转换计数对象：**按峰计数**，即统计「（子序列，子序列中的一个峰）」对数。

一个子序列合并后的一个峰，由四个边界点唯一确定：

- 峰段的第一个选中点 $i$ 与最后一个选中点 $j$，$a_i=a_j=v$；
- 峰左侧相邻段的最后一个选中点 $p$，满足 $p<i$ 且 $a_p<v$；
- 峰右侧相邻段的最前一个选中点 $q$，满足 $q>j$ 且 $a_q<v$。

合法性子序列需满足：$(p,i)$ 与 $(j,q)$ 内的点都未选中（保证 $p$、$q$ 与峰段相邻）；$(i,j)$ 内被选中的点值都等于 $v$（未选中的随意）；$p$ 之前与 $q$ 之后的点随意。于是一个四元组 $(p,i,j,q)$ 对应的子序列数为

$$2^{\,p-1}\cdot 2^{\,c(i,j)}\cdot 2^{\,n-q},$$

其中 $c(i,j)$ 为 $(i,j)$ 内值等于 $v$ 的点数。

把与 $i$、$j$ 相关的部分分离，定义

$$L(i)=\sum_{\substack{p<i\\a_p<a_i}}2^{\,p-1},\qquad R(j)=\sum_{\substack{q>j\\a_q<a_j}}2^{\,n-q},$$

则答案为 $\displaystyle\sum_{i\le j,\ a_i=a_j}L(i)\cdot 2^{\,c(i,j)}\cdot R(j)$。

**预处理 $L$ 与 $R$**。值域离散化后，$L(i)$ 就是「值严格小于 $a_i$ 的位置」上 $2^{p-1}$ 的前缀和：从左到右扫描，用树状数组按下标（离散化后的值）维护 $2^{p-1}$，查询值小于 $a_i$ 的前缀和即得 $L(i)$，再把 $2^{i-1}$ 加入位置 $a_i$。$R$ 同理从右往左扫，维护 $2^{n-q}$。预处理 $2$ 的幂后两部分均为 $O(n\log n)$。

**按值合并**。固定值 $v$，设其出现位置为 $p_1<p_2<\cdots<p_c$。对 $(i,j)=(p_a,p_b)$（$a\le b$），$c(i,j)=b-a-1$，该值的总贡献为

$$\sum_{a\le b}L(p_a)\cdot 2^{\,b-a-1}\cdot R(p_b).$$

按 $b$ 从小到大扫描，维护 $\textit{acc}_b=\sum_{a<b}L(p_a)\cdot 2^{\,b-a-1}$，每步 $\textit{acc}\leftarrow 2\cdot\textit{acc}+L(p_{b-1})$，则 $b$ 处的贡献为 $R(p_b)\cdot\bigl(L(p_b)+\textit{acc}_b\bigr)$（$a=b$ 时中间无点，因子为 $1$，已含在 $L(p_b)$ 项中）。每组扫描 $O(c)$，总计 $O(n)$。

所有乘法均在模 $998244353$ 意义下进行，两个小于模数的数相乘不超过 $10^{18}$，不会溢出 `Int64`。

## 复杂度

离散化与两遍树状数组 $O(n\log n)$，按值分组扫描 $O(n)$，总复杂度 $O(n\log n)$，空间 $O(n)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

```cangjie
import std.env.*
import std.collection.*
import std.sort.*

const MOD: Int64 = 998244353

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

var bit = Array<Int64>(0, { _ => 0 })
var bitN: Int64 = 0

func bitAdd(idx: Int64, delta: Int64) {
    var i = idx
    while (i <= bitN) {
        bit[i] = (bit[i] + delta) % MOD
        i += i & (-i)
    }
}

func bitSum(idx: Int64): Int64 {
    var i = idx
    var s: Int64 = 0
    while (i > 0) {
        s = (s + bit[i]) % MOD
        i -= i & (-i)
    }
    return s
}

func comp(x: Int64, uniq: ArrayList<Int64>): Int64 {
    var lo: Int64 = 0
    var hi: Int64 = uniq.size - 1
    while (lo < hi) {
        let mid = (lo + hi) / 2
        if (uniq[mid] < x) {
            lo = mid + 1
        } else {
            hi = mid
        }
    }
    return lo + 1
}

main() {
    gdata = getStdIn().readToEnd().getOrThrow().toArray()
    let n = nextInt()
    let a = Array<Int64>(n, { _ => nextInt() })

    let vals = a.clone()
    sort(vals)
    let uniq = ArrayList<Int64>()
    for (i in 0..n) {
        if (i == 0 || vals[i] != vals[i - 1]) {
            uniq.add(vals[i])
        }
    }
    let m = uniq.size

    let cp = Array<Int64>(n, { _ => 0 })
    for (i in 0..n) {
        cp[i] = comp(a[i], uniq)
    }

    let pow2 = Array<Int64>(n + 1, { _ => 0 })
    pow2[0] = 1
    var i: Int64 = 1
    while (i <= n) {
        pow2[i] = pow2[i - 1] * 2 % MOD
        i += 1
    }

    // L[i] = sum_{p<=i, a_p < a_i} 2^{p-1}  (1-based p)
    bitN = m
    bit = Array<Int64>(m + 2, { _ => 0 })
    let L = Array<Int64>(n, { _ => 0 })
    for (i in 0..n) {
        L[i] = bitSum(cp[i] - 1)
        bitAdd(cp[i], pow2[i])
    }

    // R[j] = sum_{q>=j, a_q < a_j} 2^{n-q}  (1-based q)
    bit = Array<Int64>(m + 2, { _ => 0 })
    let R = Array<Int64>(n, { _ => 0 })
    var j: Int64 = n - 1
    while (j >= 0) {
        R[j] = bitSum(cp[j] - 1)
        bitAdd(cp[j], pow2[n - 1 - j])
        j -= 1
    }

    // order indices by (compressed value, position)
    let enc = Array<Int64>(n, { _ => 0 })
    for (i in 0..n) {
        enc[i] = cp[i] * n + i
    }
    sort(enc)

    var total: Int64 = 0
    var acc: Int64 = 0
    var prevCp: Int64 = -1
    for (i in 0..n) {
        let idx = enc[i] % n
        let c = cp[idx]
        if (c != prevCp) {
            acc = 0
            prevCp = c
        }
        total = (total + R[idx] * ((L[idx] + acc) % MOD)) % MOD
        acc = (acc * 2 + L[idx]) % MOD
    }
    println(total)
}
```

</details>
