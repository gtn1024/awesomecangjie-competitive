import std.env.*

var gdata = Array<Byte>(0, { _ => 0 })
var gpos: Int64 = 0

func nextInt(): Int64 {
    while (gpos < gdata.size && Int64(gdata[gpos]) <= 32) {
        gpos += 1
    }
    var neg = false
    if (gpos < gdata.size && gdata[gpos] == 45) {
        neg = true
        gpos += 1
    }
    var x: Int64 = 0
    while (gpos < gdata.size && Int64(gdata[gpos]) > 32) {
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
    let n = nextInt()
    let s = nextInt()
    let l = nextInt()
    let a = Array<Int64>(n + 2, { _ => 0 })
    for (i in 1..=n) {
        a[i] = nextInt()
    }
    let INF: Int64 = 1 << 40
    let dp = Array<Int64>(n + 2, { _ => INF })
    dp[0] = 0
    let mxq = Array<Int64>(n + 2, { _ => 0 })
    let mnq = Array<Int64>(n + 2, { _ => 0 })
    let dq = Array<Int64>(n + 2, { _ => 0 })
    var mxh: Int64 = 0
    var mxt: Int64 = 0
    var mnh: Int64 = 0
    var mnt: Int64 = 0
    var dh: Int64 = 0
    var dt: Int64 = 0
    var p: Int64 = 1
    for (i in 1..=n) {
        while (mxt > mxh && a[mxq[mxt - 1]] <= a[i]) {
            mxt -= 1
        }
        mxq[mxt] = i
        mxt += 1
        while (mnt > mnh && a[mnq[mnt - 1]] >= a[i]) {
            mnt -= 1
        }
        mnq[mnt] = i
        mnt += 1
        while (a[mxq[mxh]] - a[mnq[mnh]] > s) {
            if (mxq[mxh] == p) {
                mxh += 1
            }
            if (mnq[mnh] == p) {
                mnh += 1
            }
            p += 1
        }
        let j = i - l
        if (j >= 0) {
            while (dt > dh && dp[dq[dt - 1]] >= dp[j]) {
                dt -= 1
            }
            dq[dt] = j
            dt += 1
        }
        while (dt > dh && dq[dh] < p - 1) {
            dh += 1
        }
        if (dt > dh) {
            dp[i] = dp[dq[dh]] + 1
        }
    }
    if (dp[n] >= INF) {
        println(-1)
    } else {
        println(dp[n])
    }
}
