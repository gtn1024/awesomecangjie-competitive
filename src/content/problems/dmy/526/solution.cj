import std.env.*

var gdata = Array<Byte>(0, { _ => 0 })
var gpos: Int64 = 0

func nextInt(): Int64 {
    while (gpos < gdata.size && Int64(gdata[gpos]) <= 32) {
        gpos += 1
    }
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
    let m = nextInt()
    let e = nextInt()
    let c = Array<Int64>(n + 1, { _ => 0 })
    let deg = Array<Int64>(m + 1, { _ => 0 })
    let f1 = Array<Int64>(m + 1, { _ => 0 })
    let f2 = Array<Int64>(m + 1, { _ => 0 })
    for (_ in 0..e) {
        let u = nextInt()
        let v = nextInt()
        deg[v] += 1
        if (deg[v] == 1) {
            f1[v] = u
        } else if (deg[v] == 2) {
            f2[v] = u
        }
    }
    let base = n + 1
    var cap: Int64 = 8
    while (cap < 2 * e + 2) {
        cap = cap * 2
    }
    let mask = cap - 1
    let hkey = Array<Int64>(cap, { _ => -1 })
    let hcnt = Array<Int64>(cap, { _ => 0 })
    var z: Int64 = 0
    for (v in 1..=m) {
        let d = deg[v]
        if (d == 0) {
            z += 1
        } else if (d == 1) {
            c[f1[v]] += 1
        } else if (d == 2) {
            var a = f1[v]
            var b = f2[v]
            if (a > b) {
                let t = a
                a = b
                b = t
            }
            let k = a * base + b
            let sq = k * 1000003
            var idx = (sq ^ (sq >> 17)) & mask
            while (true) {
                if (hkey[idx] == k) {
                    hcnt[idx] += 1
                    break
                }
                if (hkey[idx] == -1) {
                    hkey[idx] = k
                    hcnt[idx] = 1
                    break
                }
                idx = (idx + 1) & mask
            }
        }
    }
    var best1: Int64 = 0
    var best2: Int64 = 0
    for (u in 1..=n) {
        let x = c[u]
        if (x > best1) {
            best2 = best1
            best1 = x
        } else if (x > best2) {
            best2 = x
        }
    }
    var ans = z + best1 + best2
    for (idx in 0..cap) {
        let k = hkey[idx]
        if (k >= 0) {
            let a = k / base
            let b = k % base
            let val = z + c[a] + c[b] + hcnt[idx]
            if (val > ans) {
                ans = val
            }
        }
    }
    println(ans)
}
