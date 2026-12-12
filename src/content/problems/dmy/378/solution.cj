import std.env.*
import std.convert.*

class MinHeap {
    var hd: Array<Int64>
    var hv: Array<Int64>
    var sz: Int64

    init(cap: Int64) {
        let c = cap
        hd = Array<Int64>(c, { _ => 0 })
        hv = Array<Int64>(c, { _ => 0 })
        sz = 0
    }

    func push(d: Int64, v: Int64): Unit {
        sz += 1
        var i = sz
        while (i > 1) {
            let p = i / 2
            if (hd[p] <= d) {
                break
            }
            hd[i] = hd[p]
            hv[i] = hv[p]
            i = p
        }
        hd[i] = d
        hv[i] = v
    }

    func pop(): (Int64, Int64) {
        let topd = hd[1]
        let topv = hv[1]
        let lastd = hd[sz]
        let lastv = hv[sz]
        sz -= 1
        var i = 1
        while (i * 2 <= sz) {
            var c = i * 2
            if (c + 1 <= sz && hd[c + 1] < hd[c]) {
                c += 1
            }
            if (hd[c] < lastd) {
                hd[i] = hd[c]
                hv[i] = hv[c]
                i = c
            } else {
                break
            }
        }
        hd[i] = lastd
        hv[i] = lastv
        return (topd, topv)
    }

    func empty(): Bool {
        return sz == 0
    }
}

main() {
    let reader = getStdIn()
    let nm = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = nm[0]
    let m = nm[1]

    let head = Array<Int64>(n, { _ => -1 })
    let to = Array<Int64>(m, { _ => 0 })
    let nxt = Array<Int64>(m, { _ => 0 })
    let ew = Array<Int64>(m, { _ => 0 })
    let er = Array<Int64>(m, { _ => 0 })
    let eb = Array<Int64>(m, { _ => 0 })
    var cnt = 0
    var i = 0
    while (i < m) {
        let line = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let u = line[0] - 1
        let v = line[1] - 1
        to[cnt] = v
        ew[cnt] = line[2]
        er[cnt] = line[3]
        eb[cnt] = line[4]
        nxt[cnt] = head[u]
        head[u] = cnt
        cnt += 1
        i += 1
    }

    let V = 4 * n
    let INF = 4611686018427387904
    let dist = Array<Int64>(V, { _ => INF })
    let heap = MinHeap(12 * m + 10)

    dist[0] = 0
    heap.push(0, 0)
    while (!heap.empty()) {
        let (d, u) = heap.pop()
        if (d != dist[u]) {
            continue
        }
        let mask = u / n
        let x = u % n
        var e = head[x]
        while (e != -1) {
            let v = to[e]
            let w = ew[e]
            let nd0 = d + w
            let id0 = mask * n + v
            if (nd0 < dist[id0]) {
                dist[id0] = nd0
                heap.push(nd0, id0)
            }
            if ((mask & 1) == 0) {
                let nd1 = d + w - er[e]
                let id1 = (mask | 1) * n + v
                if (nd1 < dist[id1]) {
                    dist[id1] = nd1
                    heap.push(nd1, id1)
                }
            }
            if ((mask & 2) == 0) {
                let nd2 = d + w - eb[e]
                let id2 = (mask | 2) * n + v
                if (nd2 < dist[id2]) {
                    dist[id2] = nd2
                    heap.push(nd2, id2)
                }
            }
            e = nxt[e]
        }
    }

    var ans = INF
    var mask = 0
    while (mask < 4) {
        let d = dist[mask * n + n - 1]
        if (d < ans) {
            ans = d
        }
        mask += 1
    }
    println(ans)
}
