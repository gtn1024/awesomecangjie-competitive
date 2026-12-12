import std.env.*

func readNum(s: String): Int64 {
    var x: Int64 = 0
    for (ch in s) {
        let c = Int64(ch)
        if (c > 32) {
            x = x * 10 + (c - 48)
        }
    }
    return x
}

func powMod(b: Int64, e: Int64, md: Int64): Int64 {
    var res: Int64 = 1 % md
    var base: Int64 = b % md
    var ex = e
    while (ex > 0) {
        if (ex % 2 == 1) {
            res = res * base % md
        }
        base = base * base % md
        ex /= 2
    }
    return res
}

func modInv(a: Int64, md: Int64): Int64 {
    var r0 = md
    var r1 = a % md
    var t0: Int64 = 0
    var t1: Int64 = 1
    while (r1 != 0) {
        let q = r0 / r1
        let nr = r0 - q * r1
        r0 = r1
        r1 = nr
        let nt = t0 - q * t1
        t0 = t1
        t1 = nt
    }
    var res = t0 % md
    if (res < 0) {
        res += md
    }
    return res
}

main() {
    let reader = getStdIn()
    let m = readNum(reader.readln().getOrThrow())
    let sa = reader.readln().getOrThrow()
    var am: Int64 = 0
    var la: Int64 = 0
    for (ch in sa) {
        let c = Int64(ch)
        if (c > 32) {
            am = (am * 10 + (c - 48)) % m
            la += 1
        }
    }
    var v2: Int64 = 0
    var t = m
    while (t % 2 == 0) {
        t /= 2
        v2 += 1
    }
    var v5: Int64 = 0
    t = m
    while (t % 5 == 0) {
        t /= 5
        v5 += 1
    }
    var e2 = la
    if (v2 < e2) {
        e2 = v2
    }
    var e5 = la
    if (v5 < e5) {
        e5 = v5
    }
    var g: Int64 = 1
    var i: Int64 = 0
    while (i < e2) {
        g *= 2
        i += 1
    }
    i = 0
    while (i < e5) {
        g *= 5
        i += 1
    }
    if (am % g != 0) {
        println("NO")
    } else {
        let m2 = m / g
        var r2: Int64 = 0
        if (m2 > 1) {
            let q = powMod(2, la - e2, m2) * powMod(5, la - e5, m2) % m2
            let inv = modInv(q, m2)
            let ag = am / g % m2
            r2 = (m2 - ag * inv % m2) % m2
        }
        var pm: Int64 = 1 % m
        var p: Int64 = 10 % m
        var t10: Int64 = 1
        var len: Int64 = 1
        let limit = m2 + 60
        var found = false
        var delta: Int64 = 0
        while (len <= limit && !found) {
            let r1 = (m - am * p % m) % m
            if (r1 % m2 == r2) {
                var d = (r1 - pm) % m
                if (d < 0) {
                    d += m
                }
                if (len > 7 || t10 + d < t10 * 10) {
                    found = true
                    delta = d
                }
            }
            if (!found) {
                pm = pm * 10 % m
                p = p * 10 % m
                if (t10 <= 100000000000000000) {
                    t10 *= 10
                }
                len += 1
            }
        }
        if (!found) {
            println("NO")
        } else if (len <= 18) {
            println(t10 + delta)
        } else {
            let sb = StringBuilder()
            sb.append("1")
            var z: Int64 = 0
            while (z < len - 8) {
                sb.append("0")
                z += 1
            }
            let ds = delta.toString()
            z = 0
            while (z < 7 - ds.size) {
                sb.append("0")
                z += 1
            }
            sb.append(ds)
            println(sb.toString())
        }
    }
}
