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
    let q = nextInt()
    let a = Array<Int64>(n, { i => nextInt() })

    let logs = Array<Int64>(n + 1, { _ => 0 })
    for (i in 2..=n) {
        logs[i] = logs[i / 2] + 1
    }

    let logN = Int64(logs[n]) + 1
    let st = Array<Array<Int64>>(logN, { _ => Array<Int64>(n, { _ => 0 }) })
    for (i in 0..n) {
        st[0][i] = i
    }
    for (k in 1..logN) {
        let len = Int64(1) << k
        var i: Int64 = 0
        while (i + len <= n) {
            let x = st[k - 1][i]
            let y = st[k - 1][i + (Int64(1) << (k - 1))]
            st[k][i] = if (a[x] >= a[y]) { x } else { y }
            i += 1
        }
    }

    let ngr = Array<Int64>(n, { _ => n })
    var stack = Array<Int64>(n, { _ => 0 })
    var top: Int64 = 0
    for (i in 0..n) {
        while (top > 0 && a[i] > a[stack[top - 1]]) {
            top -= 1
            ngr[stack[top]] = i
        }
        stack[top] = i
        top += 1
    }

    let ngl = Array<Int64>(n, { _ => -1 })
    top = 0
    var i = n - 1
    while (i >= 0) {
        while (top > 0 && a[i] > a[stack[top - 1]]) {
            top -= 1
            ngl[stack[top]] = i
        }
        stack[top] = i
        top += 1
        i -= 1
    }

    let posOf = Array<Int64>(n + 1, { _ => 0 })
    for (i in 0..n) {
        posOf[a[i]] = i
    }

    let depL = Array<Int64>(n, { _ => 0 })
    let depR = Array<Int64>(n, { _ => 0 })
    var v = n
    while (v >= 1) {
        let p = posOf[v]
        if (ngr[p] < n) {
            depL[p] = depL[ngr[p]] + 1
        }
        if (ngl[p] >= 0) {
            depR[p] = depR[ngl[p]] + 1
        }
        v -= 1
    }

    for (_ in 0..q) {
        let l = nextInt() - 1
        let r = nextInt() - 1
        let len = r - l + 1
        let k = logs[len]
        let step = Int64(1) << k
        let x = st[k][l]
        let y = st[k][r - step + 1]
        let m = if (a[x] >= a[y]) { x } else { y }

        let dl = depL[l] - depL[m]
        let dr = depR[r] - depR[m]
        if (dl == 0 || dr == 0 || dl % 2 != dr % 2) {
            println("First")
        } else {
            println("Second")
        }
    }
}
