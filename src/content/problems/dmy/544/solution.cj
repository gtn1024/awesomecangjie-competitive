import std.env.*

var gdata = Array<Byte>(0, { _ => 0 })
var gpos: Int64 = 0

func nextInt(): Int64 {
    while (gpos < gdata.size && Int64(gdata[gpos]) <= 32) { gpos += 1 }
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
    let nn = n
    let head = Array<Int64>(nn + 1, { _ => -1 })
    let to = Array<Int64>(2 * nn, { _ => 0 })
    let nxt = Array<Int64>(2 * nn, { _ => -1 })
    var ec: Int64 = 0
    for (i in 0..(nn - 1)) {
        let x = nextInt()
        let y = nextInt()
        to[ec] = y
        nxt[ec] = head[x]
        head[x] = ec
        ec += 1
        to[ec] = x
        nxt[ec] = head[y]
        head[y] = ec
        ec += 1
    }

    let par = Array<Int64>(nn + 1, { _ => 0 })
    let order = Array<Int64>(nn + 1, { _ => 0 })
    var cnt: Int64 = 0
    order[0] = 1
    par[1] = 0
    cnt = 1
    var i: Int64 = 0
    while (i < cnt) {
        let u = order[i]
        i += 1
        var e = head[u]
        while (e != -1) {
            let v = to[e]
            if (v != par[u]) {
                par[v] = u
                order[cnt] = v
                cnt += 1
            }
            e = nxt[e]
        }
    }

    let dp = Array<Int64>(nn + 1, { _ => 1 })
    var idx = cnt - 1
    while (idx >= 0) {
        let u = order[idx]
        var prod: Int64 = 1
        var e = head[u]
        while (e != -1) {
            let v = to[e]
            if (v != par[u]) {
                prod = prod * ((dp[v] + 1) % m) % m
            }
            e = nxt[e]
        }
        dp[u] = prod
        idx -= 1
    }

    let g = Array<Int64>(nn + 1, { _ => 0 })
    let pre = Array<Int64>(nn + 2, { _ => 1 })
    let suf = Array<Int64>(nn + 2, { _ => 1 })
    let kids = Array<Int64>(nn + 1, { _ => 0 })
    g[1] = 1
    var oi: Int64 = 0
    while (oi < cnt) {
        let u = order[oi]
        oi += 1
        var k: Int64 = 0
        var e = head[u]
        while (e != -1) {
            let v = to[e]
            if (v != par[u]) {
                kids[k] = v
                k += 1
            }
            e = nxt[e]
        }
        pre[0] = 1
        var j: Int64 = 0
        while (j < k) {
            pre[j + 1] = pre[j] * ((dp[kids[j]] + 1) % m) % m
            j += 1
        }
        suf[k] = 1
        j = k - 1
        while (j >= 0) {
            suf[j] = suf[j + 1] * ((dp[kids[j]] + 1) % m) % m
            j -= 1
        }
        j = 0
        while (j < k) {
            let others = pre[j] * suf[j + 1] % m
            g[kids[j]] = (1 + g[u] * others % m) % m
            j += 1
        }
    }

    for (v in 1..=nn) {
        println(dp[v] * g[v] % m)
    }
}
