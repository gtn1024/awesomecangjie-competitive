import std.env.*
import std.convert.*
import std.sort.*

class Active {
    let MOD: Int64 = 998244353
    var parent: Array<Int64>
    var len: Array<Int64>
    var P: Array<Int64>
    var sum: Int64

    init(parent: Array<Int64>, len: Array<Int64>, P: Array<Int64>) {
        this.parent = parent
        this.len = len
        this.P = P
        this.sum = 0
    }

    func find(x: Int64): Int64 {
        var u = x
        while (parent[u] != u) {
            parent[u] = parent[parent[u]]
            u = parent[u]
        }
        return u
    }

    func activate(i: Int64): Unit {
        parent[i] = i
        len[i] = 1
        sum = (sum + P[1]) % MOD
        if (i > 0 && parent[i - 1] != -1) {
            merge(i, i - 1)
        }
        if (i + 1 < parent.size && parent[i + 1] != -1) {
            merge(i, i + 1)
        }
    }

    func merge(x: Int64, y: Int64): Unit {
        let rx = find(x)
        let ry = find(y)
        if (rx == ry) {
            return
        }
        let lx = len[rx]
        let ly = len[ry]
        sum = ((sum - P[lx] - P[ly]) % MOD + MOD) % MOD
        sum = (sum + P[lx + ly]) % MOD
        parent[ry] = rx
        len[rx] = lx + ly
    }
}

main() {
    let MOD: Int64 = 998244353
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let p = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ q: String => Int64.parse(q) })

    let nn = n
    var idx = Array<Int64>(nn, { i => Int64(i) })
    sort(idx, by: { x: Int64, y: Int64 =>
        if (a[x] > a[y]) {
            Ordering.LT
        } else if (a[x] < a[y]) {
            Ordering.GT
        } else {
            Ordering.EQ
        }
    })
    let P = Array<Int64>(nn + 1, { i => if (i == 0) { 0 } else { p[i - 1] } })
    let parent = Array<Int64>(nn, { _ => -1 })
    let len = Array<Int64>(nn, { _ => 0 })
    let active = Active(parent, len, P)

    var ans: Int64 = 0
    var i: Int64 = 0
    while (i < nn) {
        let v = a[idx[i]]
        if (v == 0) {
            break
        }
        while (i < nn && a[idx[i]] == v) {
            active.activate(idx[i])
            i += 1
        }
        let w = if (i < nn) { a[idx[i]] } else { 0 }
        let cnt = v - w
        ans = (ans + (cnt % MOD) * active.sum) % MOD
    }
    println(ans)
}
