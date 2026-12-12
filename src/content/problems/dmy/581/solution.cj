import std.env.*
import std.sort.*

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
    let who = Array<Int64>(n + 1, { i => i })
    let curPos = Array<Int64>(n + 1, { i => i })
    let curStart = Array<Int64>(n + 1, { _ => 0 })
    let total = 2 * m + n
    let keys = Array<Int64>(total, { _ => 0 })
    var idx = 0
    let mask = 262143
    var t = 1
    while (t <= m) {
        let a = nextInt()
        let b = nextInt()
        let x = who[a]
        let y = who[b]
        keys[idx] = ((x * (n + 1) + curPos[x]) << 18) + (t - curStart[x])
        idx += 1
        curPos[x] = b
        curStart[x] = t
        keys[idx] = ((y * (n + 1) + curPos[y]) << 18) + (t - curStart[y])
        idx += 1
        curPos[y] = a
        curStart[y] = t
        who[a] = y
        who[b] = x
        t += 1
    }
    var x = 1
    while (x <= n) {
        keys[idx] = ((x * (n + 1) + curPos[x]) << 18) + (m - curStart[x] + 1)
        idx += 1
        x += 1
    }
    sort(keys)
    let ans = Array<Int64>(n + 1, { _ => 0 })
    var i = 0
    while (i < total) {
        let pk = keys[i] >> 18
        var c = 0
        while (i < total && (keys[i] >> 18) == pk) {
            c += keys[i] & mask
            i += 1
        }
        let piece = pk / (n + 1)
        ans[piece] += c * (c - 1) / 2
    }
    x = 1
    while (x <= n) {
        if (x > 1) {
            print(" ")
        }
        print(ans[x])
        x += 1
    }
    println("")
}
