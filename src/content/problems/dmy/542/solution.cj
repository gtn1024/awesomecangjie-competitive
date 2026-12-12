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
    let a = Array<Int64>(n, { _ => 0 })
    for (i in 0..n) {
        if (nextInt() == 1) {
            a[i] = 1
        } else {
            a[i] = -1
        }
    }
    let m = n - 1
    let head = Array<Int64>(n, { _ => -1 })
    let nxt = Array<Int64>(2 * m, { _ => 0 })
    let to = Array<Int64>(2 * m, { _ => 0 })
    var ec = 0
    for (_ in 0..m) {
        let u = nextInt() - 1
        let v = nextInt() - 1
        to[ec] = v
        nxt[ec] = head[u]
        head[u] = ec
        ec += 1
        to[ec] = u
        nxt[ec] = head[v]
        head[v] = ec
        ec += 1
    }

    let par = Array<Int64>(n, { _ => -2 })
    let order = Array<Int64>(n, { _ => 0 })
    var oc = 0
    par[0] = -1
    order[0] = 0
    oc = 1
    var qi = 0
    while (qi < oc) {
        let u = order[qi]
        qi += 1
        var e = head[u]
        while (e != -1) {
            let v = to[e]
            if (v != par[u]) {
                par[v] = u
                order[oc] = v
                oc += 1
            }
            e = nxt[e]
        }
    }

    let down = Array<Int64>(n, { _ => 0 })
    for (i in 0..n) {
        down[i] = a[i]
    }
    var i = n - 1
    while (i >= 1) {
        let v = order[i]
        if (down[v] > 0) {
            down[par[v]] += down[v]
        }
        i -= 1
    }

    let up = Array<Int64>(n, { _ => 0 })
    for (j in 1..n) {
        let v = order[j]
        let p = par[v]
        var d = down[p]
        if (down[v] > 0) {
            d -= down[v]
        }
        let val = d + up[p]
        if (val > 0) {
            up[v] = val
        }
    }

    for (v in 0..n) {
        if (v > 0) {
            print(" ")
        }
        print(down[v] + up[v])
    }
    println()
}
