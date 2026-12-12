import std.env.*
import std.convert.*
import std.sort.*

func findRoot(p: Array<Int64>, start: Int64): Int64 {
    var x = start
    var r = x
    while (p[r] != r) {
        r = p[r]
    }
    while (p[x] != x) {
        let y = p[x]
        p[x] = r
        x = y
    }
    return r
}

main() {
    let reader = getStdIn()
    let nm = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = nm[0]
    let m = nm[1]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    // 每条边按 max(a_u, a_v) 排序；键低位存放边编号，权重上限 1e9 < 2^30，编号 < 2^18
    let pw: Int64 = 262144
    let mask = pw - 1
    let eu = Array<Int64>(m, { _ => 0 })
    let ev = Array<Int64>(m, { _ => 0 })
    let keys = Array<Int64>(m, { _ => 0 })
    for (i in 0..m) {
        let uv = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let u = uv[0] - 1
        let v = uv[1] - 1
        eu[i] = u
        ev[i] = v
        let w = if (a[u] > a[v]) {
            a[u]
        } else {
            a[v]
        }
        keys[i] = w * pw + i
    }
    sort(keys)

    let size = 2 * n
    let p = Array<Int64>(size, { i: Int64 => i })
    let sm = Array<Int64>(size, { _ => 0 })
    let lv = Array<Int64>(size, { _ => 0 })
    let lch = Array<Int64>(size, { _ => -1 })
    let rch = Array<Int64>(size, { _ => -1 })
    for (i in 0..n) {
        sm[i] = a[i]
    }

    var tot = n
    var used: Int64 = 0
    for (k in keys) {
        let idx = k & mask
        let x = findRoot(p, eu[idx])
        let y = findRoot(p, ev[idx])
        if (x == y) {
            continue
        }
        let z = tot
        tot += 1
        lv[z] = k / pw
        sm[z] = sm[x] + sm[y]
        lch[z] = x
        rch[z] = y
        p[x] = z
        p[y] = z
        p[z] = z
        used += 1
        if (used == n - 1) {
            break
        }
    }

    let root = findRoot(p, 0)
    let good = Array<Bool>(size, { _ => false })
    let stk = Array<Int64>(size, { _ => 0 })
    var sp: Int64 = 0
    good[root] = true
    stk[sp] = root
    sp += 1
    var answer: Int64 = 0
    while (sp > 0) {
        sp -= 1
        let x = stk[sp]
        if (x < n) {
            if (good[x]) {
                answer += 1
            }
            continue
        }
        let c0 = lch[x]
        let c1 = rch[x]
        let g = good[x]
        good[c0] = g && (sm[c0] >= lv[x])
        good[c1] = g && (sm[c1] >= lv[x])
        stk[sp] = c0
        sp += 1
        stk[sp] = c1
        sp += 1
    }
    println(answer)
}
