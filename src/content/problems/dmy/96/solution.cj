import std.convert.*
import std.env.*
import std.collection.*

let MOD: Int64 = 998244353

func powMod(base: Int64, exp: Int64): Int64 {
    var b = base % MOD
    var e = exp
    var r: Int64 = 1
    while (e > 0) {
        if ((e & 1) == 1) {
            r = r * b % MOD
        }
        b = b * b % MOD
        e = e >> 1
    }
    return r
}

main(): Int64 {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let p = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ x => Int64.parse(x) })
    let A = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ x => Int64.parse(x) })

    // children of each node (1-indexed); p_i in [0,n-1], 0 = virtual root
    let children = Array<ArrayList<Int64>>(n + 1, { _ => ArrayList<Int64>() })
    var i = 1
    while (i <= n) {
        children[p[i - 1]].add(i)
        i += 1
    }

    // factorials
    let fact = Array<Int64>(n + 1, { _ => 1 })
    var k = 2
    while (k <= n) {
        fact[k] = fact[k - 1] * k % MOD
        k += 1
    }

    // dp[u], sz[u], denom[u] (product of fact[sz[c]] over children c).
    // Since p_i < i, children have larger index than parent: process u = n..1.
    let sz = Array<Int64>(n + 1, { _ => 1 })
    let dp = Array<Int64>(n + 1, { _ => 1 })
    let denom = Array<Int64>(n + 1, { _ => 1 })
    var u = n
    while (u >= 1) {
        dp[u] = dp[u] * fact[sz[u] - 1] % MOD * powMod(denom[u], MOD - 2) % MOD
        let par = p[u - 1]
        if (par != 0) {
            sz[par] += sz[u]
            dp[par] = dp[par] * dp[u] % MOD
            denom[par] = denom[par] * fact[sz[u]] % MOD
        }
        u -= 1
    }

    // Linear inverse table for 1..n (used to divide by `remain` = n-pos in [1,n]).
    let invTab = Array<Int64>(n + 1, { _ => 0 })
    invTab[1] = 1
    var j = 2
    while (j <= n) {
        let jj = j
        invTab[jj] = (MOD - (MOD / jj)) * invTab[MOD % jj] % MOD
        j += 1
    }

    // BIT over node indices 1..n storing sz[v] of currently-available roots.
    let bit = Array<Int64>(n + 2, { _ => 0 })
    func bitUpdate(idx0: Int64, val: Int64) {
        var idx = idx0
        while (idx <= n) {
            bit[idx] += val
            idx += idx & (-idx)
        }
    }
    func bitQuery(idx0: Int64): Int64 {
        var s: Int64 = 0
        var idx = idx0
        while (idx > 0) {
            s += bit[idx]
            idx -= idx & (-idx)
        }
        return s
    }

    // Initialize S = all roots (children of 0).
    // base = n! * prod(dp[r]) / prod(sz[r]!)  over roots r in S.
    var base: Int64 = fact[n]
    for (r in children[0]) {
        bitUpdate(r, sz[r])
        base = base * dp[r] % MOD * powMod(fact[sz[r]], MOD - 2) % MOD
    }

    var ans: Int64 = 0
    var pos = 0
    while (pos < n) {
        let ai = A[pos]
        let remain = n - pos
        let sumLess = bitQuery(ai - 1)
        if (sumLess > 0) {
            let term = base * (sumLess % MOD) % MOD * invTab[remain] % MOD
            ans = (ans + term) % MOD
        }
        // Commit A[pos] = ai as the chosen node at this position.
        bitUpdate(ai, -sz[ai])
        for (c in children[ai]) {
            bitUpdate(c, sz[c])
        }
        // base <- base * sz[ai] / remain  (mod MOD)
        base = base * (sz[ai] % MOD) % MOD * invTab[remain] % MOD
        pos += 1
    }

    println(ans % MOD)
    return 0
}
