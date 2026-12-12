import std.env.*
import std.convert.*
import std.collection.*

var parent = Array<Int64>(0, { _ => 0 })

func find(x: Int64): Int64 {
    var cur = x
    while (parent[cur] != cur) {
        cur = parent[cur]
    }
    var y = x
    while (parent[y] != cur) {
        let nxt = parent[y]
        parent[y] = cur
        y = nxt
    }
    return cur
}

main() {
    let reader = getStdIn()
    let line0 = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    let nn = line0[0]
    let mm = line0[1]
    var eu = Array<Int64>(mm, { _ => 0 })
    var ev = Array<Int64>(mm, { _ => 0 })
    for (i in 0..mm) {
        let line = reader.readln().getOrThrow().split(" ", removeEmpty: true)
        let u = Int64.parse(line[0])
        let v = Int64.parse(line[1])
        eu[i] = u
        ev[i] = v
    }

    var byR = Array<ArrayList<Int64>>(nn + 2, { _ => ArrayList<Int64>() })
    var byL = Array<ArrayList<Int64>>(nn + 2, { _ => ArrayList<Int64>() })
    for (i in 0..mm) {
        let u = eu[i]
        let v = ev[i]
        byR[v].add(u)
        byL[u].add(v)
    }

    var pre = Array<Int64>(nn + 2, { _ => 0 })
    parent = Array<Int64>(nn + 1, { i => i })
    var comps: Int64 = 0
    for (i in 1..=nn) {
        comps += 1
        for (u in byR[i]) {
            let ru = find(u)
            let ri = find(i)
            if (ru != ri) {
                parent[ri] = ru
                comps -= 1
            }
        }
        pre[i] = comps
    }

    var suf = Array<Int64>(nn + 2, { _ => 0 })
    parent = Array<Int64>(nn + 1, { i => i })
    comps = 0
    var i = nn
    while (i >= 1) {
        comps += 1
        for (v in byL[i]) {
            let ri = find(i)
            let rv = find(v)
            if (ri != rv) {
                parent[rv] = ri
                comps -= 1
            }
        }
        suf[i] = comps
        i -= 1
    }

    for (k in 1..=nn) {
        let a = pre[k] + suf[k + 1]
        print(a)
        if (k < nn) {
            print(" ")
        }
    }
    println()
}
