---
oj: dmy
pid: '627'
title: 树上的约数
difficulty: 省选/NOI-
tags:
  - 树形DP
  - 数论
  - 质因数分解
timeLimit: 1s
memoryLimit: 512m
---

> 对于 $100\%$ 的数据，满足 $1\le n\le 2\times 10^5$，$1\le M\le 10^9$。

## 思路

关键观察：**约束按质因数独立**。把 $M$ 分解为 $\prod p^{e_p}$，则每个 $x_v$ 对应每个质数 $p$ 的一个指数 $a_v\in[0,e_p]$，而

$$\gcd(x_u,x_v)=c \iff \forall p,\ \min(a_u,a_v)=v_p(c),\qquad \operatorname{lcm}(x_u,x_v)=c \iff \forall p,\ \max(a_u,a_v)=v_p(c).$$

每个质数的指数选择互不影响，因此答案等于**各质数对应的树上方案数的乘积**。

若某条边的 $c\nmid M$（含某质数指数超过 $M$ 中的指数、或含 $M$ 没有的质因子），则答案为 $0$。

对每个质数 $p$（设 $e=v_p(M)$）单独做一次树形 DP。以 $1$ 为根，$\mathrm{dp}_v(a)$ 表示 $v$ 的子树全部合法、且 $a_v=a$ 的方案数。合并子树 $u$ 时，设该边对质数 $p$ 的目标指数为 $\alpha$：

- $t=1$（$\min(a,b)=\alpha$）：$a<\alpha$ 时不可行；$a=\alpha$ 时 $b$ 可以取 $[\alpha,e]$ 中任意值（后缀和）；$a>\alpha$ 时必须有 $b=\alpha$。
- $t=2$（$\max(a,b)=\alpha$）：$a>\alpha$ 时不可行；$a=\alpha$ 时 $b$ 可以取 $[0,\alpha]$ 中任意值（前缀和）；$a<\alpha$ 时必须有 $b=\alpha$。

## 复杂度

每条边的转移 $O(e)$，一个质数的 DP 为 $O(n\cdot e)$。由于 $M\le 10^9$，有 $\sum_p e_p\le \log_2 M<30$，总复杂度 $O\!\left(n\sum e_p\right)\le 2\times 10^5\times 30$，非常宽裕。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

```cangjie
import std.env.*
import std.convert.*
import std.collection.*

let MOD: Int64 = 998244353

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
    let M = nextInt()

    var primes = ArrayList<Int64>()
    var exps = ArrayList<Int64>()
    var mm = M
    var p: Int64 = 2
    while (p * p <= mm) {
        if (mm % p == 0) {
            var e: Int64 = 0
            while (mm % p == 0) {
                mm /= p
                e += 1
            }
            primes.add(p)
            exps.add(e)
        }
        p += 1
    }
    if (mm > 1) {
        primes.add(mm)
        exps.add(1)
    }
    let w = primes.size
    let m = n - 1

    var head = Array<Int64>(n, { _ => -1 })
    var nxt = Array<Int64>(2 * m, { _ => -1 })
    var to = Array<Int64>(2 * m, { _ => 0 })
    var eidOf = Array<Int64>(2 * m, { _ => 0 })
    var alphas = Array<UInt8>(m * w, { _ => 0 })
    var ok = true
    for (e in 0..m) {
        let u = nextInt() - 1
        let v = nextInt() - 1
        let t = nextInt()
        let c = nextInt()
        let i0 = 2 * e
        to[i0] = v
        nxt[i0] = head[u]
        head[u] = i0
        eidOf[i0] = e
        to[i0 + 1] = u
        nxt[i0 + 1] = head[v]
        head[v] = i0 + 1
        eidOf[i0 + 1] = e
        var cc = c
        for (i in 0..w) {
            var al: Int64 = 0
            while (cc % primes[i] == 0) {
                cc /= primes[i]
                al += 1
            }
            if (al > exps[i]) {
                ok = false
            }
            alphas[e * w + i] = UInt8(al)
        }
        if (cc > 1 || t < 1 || t > 2) {
            ok = false
        }
        if (t == 2) {
            eidOf[i0] = e + m // encode type 2 in eid for adjacency
            eidOf[i0 + 1] = e + m
        }
    }

    if (!ok) {
        println(0)
    } else {
    // iterative DFS from node 0
    var parent = Array<Int64>(n, { _ => -1 })
    var order = ArrayList<Int64>()
    var stk = Array<Int64>(n, { _ => 0 })
    var top: Int64 = 0
    stk[0] = 0
    parent[0] = 0
    while (top >= 0) {
        let v = stk[top]
        top -= 1
        order.add(v)
        var ei = head[v]
        while (ei >= 0) {
            let u = to[ei]
            if (u != parent[v]) {
                parent[u] = v
                top += 1
                stk[top] = u
            }
            ei = nxt[ei]
        }
    }

    var ans: Int64 = 1
    for (pi in 0..w) {
        let e = exps[pi]
        let sz = e + 1
        var dp = Array<Int64>(n * sz, { _ => 0 })
        var oi = order.size
        while (oi > 0) {
            oi -= 1
            let v = order[oi]
            let base = v * sz
            for (a in 0..sz) {
                dp[base + a] = 1
            }
            var ei = head[v]
            while (ei >= 0) {
                let u = to[ei]
                if (u != parent[v]) {
                    let raw = eidOf[ei]
                    let isT2 = raw >= m
                    let eid = if (isT2) { raw - m } else { raw }
                    let al = Int64(alphas[eid * w + pi])
                    let cbase = u * sz
                    if (isT2) {
                        // max(a, b) = al
                        var pref: Int64 = 0
                        for (b in 0..=al) {
                            pref += dp[cbase + b]
                            if (pref >= MOD) { pref -= MOD }
                        }
                        let dpa = dp[cbase + al]
                        for (a in 0..sz) {
                            var hv: Int64 = 0
                            if (a < al) {
                                hv = dpa
                            } else if (a == al) {
                                hv = pref
                            }
                            dp[base + a] = dp[base + a] * hv % MOD
                        }
                    } else {
                        // min(a, b) = al
                        var suff: Int64 = 0
                        for (b in al..sz) {
                            suff += dp[cbase + b]
                            if (suff >= MOD) { suff -= MOD }
                        }
                        let dpa = dp[cbase + al]
                        for (a in 0..sz) {
                            var hv: Int64 = 0
                            if (a > al) {
                                hv = dpa
                            } else if (a == al) {
                                hv = suff
                            }
                            dp[base + a] = dp[base + a] * hv % MOD
                        }
                    }
                }
                ei = nxt[ei]
            }
        }
        let rbase = 0
        var s: Int64 = 0
        for (a in 0..sz) {
            s += dp[rbase + a]
            if (s >= MOD) { s -= MOD }
        }
        ans = ans * s % MOD
    }

    println(ans)
    }
}
```

</details>
