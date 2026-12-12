import std.env.*

var gdata = Array<Byte>(0, { _ => 0 })
var gpos: Int64 = 0
var glen: Int64 = 0

func nextInt(): Int64 {
    while (gpos < glen && Int64(gdata[gpos]) <= 32) {
        gpos += 1
    }
    var neg = false
    if (gpos < glen && Int64(gdata[gpos]) == 45) {
        neg = true
        gpos += 1
    }
    var x: Int64 = 0
    while (gpos < glen && Int64(gdata[gpos]) > 32) {
        x = x * 10 + Int64(gdata[gpos]) - 48
        gpos += 1
    }
    if (neg) {
        return -x
    }
    return x
}

main() {
    gdata = getStdIn().readToEnd().getOrThrow().toArray()
    glen = gdata.size
    let n = nextInt()
    let m = nextInt()
    let dp = Array<Int64>(m + 2, { _ => 0 })
    let diff = Array<Int64>(m + 3, { _ => 0 })
    var z: Int64 = 0
    for (_ in 0..n) {
        let r = nextInt()
        if (r == 0) {
            var cur: Int64 = 0
            for (i in 0..=z) {
                cur += diff[i]
                dp[i] += cur
            }
            for (i in 0..=(z + 1)) {
                diff[i] = 0
            }
            var p = z + 1
            while (p >= 1) {
                if (dp[p - 1] > dp[p]) {
                    dp[p] = dp[p - 1]
                }
                p -= 1
            }
            z += 1
        } else if (r > 0) {
            if (r <= z) {
                diff[r] += 1
                diff[z + 1] -= 1
            }
        } else {
            let lim = z + r
            if (lim >= 0) {
                diff[0] += 1
                diff[lim + 1] -= 1
            }
        }
    }
    var cur: Int64 = 0
    var ans: Int64 = 0
    for (i in 0..=z) {
        cur += diff[i]
        let v = dp[i] + cur
        if (v > ans) {
            ans = v
        }
    }
    println(ans)
}
