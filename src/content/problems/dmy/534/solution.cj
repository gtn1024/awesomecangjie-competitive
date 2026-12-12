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

var gheap = Array<Int64>(1, { _ => 0 })
var gheapSize: Int64 = 0

func heapPush(x: Int64) {
    gheapSize += 1
    var i = gheapSize
    gheap[i] = x
    while (i > 1 && gheap[i] < gheap[i / 2]) {
        let t = gheap[i]
        gheap[i] = gheap[i / 2]
        gheap[i / 2] = t
        i = i / 2
    }
}

func heapPop(): Int64 {
    let res = gheap[1]
    gheap[1] = gheap[gheapSize]
    gheapSize -= 1
    var i: Int64 = 1
    while (true) {
        var s = i
        let l = i * 2
        let r = i * 2 + 1
        if (l <= gheapSize && gheap[l] < gheap[s]) {
            s = l
        }
        if (r <= gheapSize && gheap[r] < gheap[s]) {
            s = r
        }
        if (s == i) {
            break
        }
        let t = gheap[i]
        gheap[i] = gheap[s]
        gheap[s] = t
        i = s
    }
    return res
}

main() {
    gdata = getStdIn().readToEnd().getOrThrow().toArray()
    let n = nextInt()
    let m = nextInt()
    let a = Array<Int64>(n + 1, { _ => 0 })
    for (i in 1..=n) {
        a[i] = nextInt()
    }
    let eu = Array<Int64>(m, { _ => 0 })
    let ev = Array<Int64>(m, { _ => 0 })
    let b = Array<Int64>(n + 1, { _ => 0 })
    for (i in 1..=n) {
        b[i] = a[i]
    }
    for (i in 0..m) {
        let u = nextInt()
        let v = nextInt()
        eu[i] = u
        ev[i] = v
        if (a[v] < b[u]) {
            b[u] = a[v]
        }
        if (a[u] < b[v]) {
            b[v] = a[u]
        }
    }
    var total: Int64 = 0
    for (i in 1..=n) {
        total += b[i]
    }
    println(total)

    let start = Array<Int64>(n + 2, { _ => 0 })
    let indeg = Array<Int64>(n + 1, { _ => 0 })
    for (i in 0..m) {
        let u = eu[i]
        let v = ev[i]
        if (b[u] > b[v]) {
            start[u + 1] = start[u + 1] + 1
            indeg[v] = indeg[v] + 1
        } else if (b[v] > b[u]) {
            start[v + 1] = start[v + 1] + 1
            indeg[u] = indeg[u] + 1
        }
    }
    for (i in 1..=n) {
        start[i + 1] = start[i + 1] + start[i]
    }
    let cur = Array<Int64>(n + 2, { i => start[i] })
    let to = Array<Int64>(m, { _ => 0 })
    for (i in 0..m) {
        let u = eu[i]
        let v = ev[i]
        if (b[u] > b[v]) {
            to[cur[u]] = v
            cur[u] = cur[u] + 1
        } else if (b[v] > b[u]) {
            to[cur[v]] = u
            cur[v] = cur[v] + 1
        }
    }

    gheap = Array<Int64>(n + 2, { _ => 0 })
    gheapSize = 0
    for (i in 1..=n) {
        if (indeg[i] == 0) {
            heapPush(i)
        }
    }
    let ans = Array<Int64>(n, { _ => 0 })
    for (k in 0..n) {
        let u = heapPop()
        ans[k] = u
        for (e in start[u]..start[u + 1]) {
            let v = to[e]
            indeg[v] = indeg[v] - 1
            if (indeg[v] == 0) {
                heapPush(v)
            }
        }
    }
    let sb = StringBuilder()
    for (k in 0..n) {
        if (k > 0) {
            sb.append(" ")
        }
        sb.append(ans[k])
    }
    println(sb.toString())
}
