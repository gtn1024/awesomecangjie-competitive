import std.env.*
import std.convert.*

const MOD: Int64 = 998244353
const ST: Int64 = 47

var head = Array<Int64>(0, { _ => 0 })
var eto = Array<Int64>(0, { _ => 0 })
var enxt = Array<Int64>(0, { _ => 0 })
var eval = Array<Int64>(0, { _ => 0 })
var esqr = Array<Bool>(0, { _ => false })
var parent = Array<Int64>(0, { _ => 0 })
var parEdge = Array<Int64>(0, { _ => 0 })
var order = Array<Int64>(0, { _ => 0 })
var farr = Array<Int32>(0, { _ => 0 })
var ans = Array<Int64>(0, { _ => 0 })

// 状态转移：Map(S + k)，状态 i 的代表 S 满足 Map(S) = i
func tIdx(i: Int64, k: Int64): Int64 {
    let s = i + k
    if (s < 23) {
        return s
    }
    return 23 + (s + 1) % 24
}

var pk = Array<Int64>(ST, { _ => 0 })
var b2 = Array<Int64>(8, { _ => 0 })
var rtab = Array<Int64>(24, { _ => 0 })

// pk[i] = k^{e_i} mod MOD；e_i = 2^i (i<23)，e_i = 2^23 * (2^(i-23) mod 119) (i>=23)
func calcPowK(k: Int64): Unit {
    var cur = k % MOD
    pk[0] = cur
    for (i in 1..23) {
        cur = cur * cur % MOD
        pk[i] = cur
    }
    b2[0] = cur * cur % MOD
    for (t in 1..7) {
        b2[t] = b2[t - 1] * b2[t - 1] % MOD
    }
    for (j in 0..24) {
        var r = rtab[j]
        var res: Int64 = 1
        var bit: Int64 = 0
        while (r > 0) {
            if ((r & 1) != 0) {
                res = res * b2[bit] % MOD
            }
            r = r / 2
            bit += 1
        }
        pk[23 + j] = res
    }
}

var wbuf = Array<Int64>(ST, { _ => 0 })
var tmpb = Array<Int64>(ST, { _ => 0 })
var outb = Array<Int64>(ST, { _ => 0 })

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())

    let m = 2 * (n - 1)
    head = Array<Int64>(n, { _ => -1 })
    eto = Array<Int64>(m, { _ => 0 })
    enxt = Array<Int64>(m, { _ => 0 })
    eval = Array<Int64>(m, { _ => 0 })
    esqr = Array<Bool>(m, { _ => false })

    var ec: Int64 = 0
    for (_ in 0..(n - 1)) {
        let parts = reader.readln().getOrThrow().split(" ", removeEmpty: true)
        let u = Int64.parse(parts[0]) - 1
        let v = Int64.parse(parts[1]) - 1
        let isMul = parts[2] == "*"
        let k = Int64.parse(parts[3])
        eto[ec] = v
        eval[ec] = k
        esqr[ec] = isMul
        enxt[ec] = head[u]
        head[u] = ec
        ec += 1
        eto[ec] = u
        eval[ec] = k
        esqr[ec] = isMul
        enxt[ec] = head[v]
        head[v] = ec
        ec += 1
    }

    rtab[0] = 1
    for (j in 1..24) {
        rtab[j] = rtab[j - 1] * 2 % 119
    }

    // BFS 求拓扑序（父先子后）
    parent = Array<Int64>(n, { _ => -1 })
    parEdge = Array<Int64>(n, { _ => -1 })
    order = Array<Int64>(n, { _ => 0 })
    var que = Array<Int64>(n, { _ => 0 })
    var qh: Int64 = 0
    var qt: Int64 = 0
    var on: Int64 = 1
    order[0] = 0
    que[qt] = 0
    qt += 1
    while (qh < qt) {
        let u = que[qh]
        qh += 1
        var e = head[u]
        while (e != -1) {
            let w = eto[e]
            if (w != parent[u]) {
                parent[w] = u
                parEdge[w] = e
                order[on] = w
                on += 1
                que[qt] = w
                qt += 1
            }
            e = enxt[e]
        }
    }

    // 自底向上：f[u] = e0 + Σ T_e(f[v])，e0 为状态 0 值 1
    farr = Array<Int32>(n * ST, { _ => 0 })
    for (u in 0..n) {
        farr[u * ST] = 1
    }
    var oi: Int64 = n - 1
    while (oi >= 1) {
        let u = order[oi]
        let p = parent[u]
        let e = parEdge[u]
        let k = eval[e]
        let uu = u * ST
        let pp = p * ST
        if (!esqr[e]) {
            for (i in 0..ST) {
                let t = tIdx(i, k)
                let a = Int64(farr[pp + t]) + Int64(farr[uu + i])
                farr[pp + t] = Int32(a % MOD)
            }
        } else {
            calcPowK(k)
            for (i in 0..ST) {
                let a = Int64(farr[pp + i]) + Int64(farr[uu + i]) * pk[i]
                farr[pp + i] = Int32(a % MOD)
            }
        }
        oi -= 1
    }

    // 自顶向下换根：T[u] = T_e(T[p] - T_e(f[u])) + f[u]，覆盖 f[u] 槽位
    ans = Array<Int64>(n, { _ => 0 })
    var s0: Int64 = 0
    for (i in 0..ST) {
        s0 += Int64(farr[i])
    }
    ans[0] = s0 % MOD
    for (oi2 in 1..n) {
        let u = order[oi2]
        let p = parent[u]
        let e = parEdge[u]
        let k = eval[e]
        let uu = u * ST
        let pp = p * ST
        if (!esqr[e]) {
            for (i in 0..ST) {
                wbuf[i] = 0
            }
            for (i in 0..ST) {
                let t = tIdx(i, k)
                wbuf[t] += Int64(farr[uu + i])
            }
            for (i in 0..ST) {
                var d = Int64(farr[pp + i]) - wbuf[i] % MOD
                if (d < 0) {
                    d += MOD
                }
                tmpb[i] = d
            }
            for (i in 0..ST) {
                outb[i] = 0
            }
            for (i in 0..ST) {
                let t = tIdx(i, k)
                outb[t] += tmpb[i]
            }
            for (i in 0..ST) {
                farr[uu + i] = Int32((outb[i] + Int64(farr[uu + i])) % MOD)
            }
        } else {
            calcPowK(k)
            for (i in 0..ST) {
                wbuf[i] = Int64(farr[uu + i]) * pk[i] % MOD
            }
            for (i in 0..ST) {
                var d = Int64(farr[pp + i]) - wbuf[i]
                if (d < 0) {
                    d += MOD
                }
                tmpb[i] = d
            }
            for (i in 0..ST) {
                outb[i] = tmpb[i] * pk[i] % MOD
            }
            for (i in 0..ST) {
                farr[uu + i] = Int32((outb[i] + Int64(farr[uu + i])) % MOD)
            }
        }
        var su: Int64 = 0
        for (i in 0..ST) {
            su += Int64(farr[uu + i])
        }
        ans[u] = su % MOD
    }

    for (u in 0..n) {
        if (u > 0) {
            print(" ")
        }
        print(ans[u])
    }
    println()
}
