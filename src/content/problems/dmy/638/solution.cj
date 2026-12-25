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

func solve() {
    let n = nextInt()
    let m = n - 1
    let a = Array<Int64>(n, { _ => 0 })
    for (i in 0..n) {
        a[i] = nextInt()
    }
    let d = Array<Int64>(m, { _ => 0 })
    for (i in 0..m) {
        d[i] = a[i] ^ a[i + 1]
    }
    var ans: Int64 = 0
    var b: Int64 = 29
    while (b >= 0) {
        let bit = Int64(1) << UInt64(b)
        var cnt: Int64 = 0
        for (i in 0..m) {
            if ((d[i] & bit) != 0) {
                cnt += 1
            }
        }
        ans += (cnt + 1) / 2
        let mask = (Int64(1) << UInt64(b + 1)) - 1
        for (i in 0..m) {
            if ((d[i] & bit) != 0) {
                d[i] ^= mask
            }
        }
        b -= 1
    }
    println(ans)
}

main() {
    gdata = getStdIn().readToEnd().getOrThrow().toArray()
    solve()
}
