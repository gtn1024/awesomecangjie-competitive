import std.env.*
import std.convert.*

// 最小堆，按距离 d 排序，值是分层图节点编号 v
class MinHeap {
    let hd: Array<Int64>
    let hv: Array<Int64>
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

    // 链式前向星存图，双向边各存一份
    let em = 2 * m
    let head = Array<Int64>(n, { _ => -1 })
    let to = Array<Int64>(em, { _ => 0 })
    let w = Array<Int64>(em, { _ => 0 })
    let nxt = Array<Int64>(em, { _ => 0 })
    var cnt = 0
    var i = 0
    while (i < m) {
        let line = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let u = line[0] - 1
        let v = line[1] - 1
        let ww = line[2]
        to[cnt] = v
        w[cnt] = ww
        nxt[cnt] = head[u]
        head[u] = cnt
        cnt += 1
        to[cnt] = u
        w[cnt] = ww
        nxt[cnt] = head[v]
        head[v] = cnt
        cnt += 1
        i += 1
    }

    // 分层图：状态 0 = 正常，状态 1 = 蓄力后待冲刺（下一条边免费）
    // 节点编号 = state * n + x
    let INF = 4611686018427387904
    let dist0 = Array<Int64>(n, { _ => INF }) // state 0
    let dist1 = Array<Int64>(n, { _ => INF }) // state 1
    let heap = MinHeap(6 * m + 16)

    dist0[0] = 0
    heap.push(0, 0) // (d, state*n+x)；state 0，x=0
    while (!heap.empty()) {
        let (d, node) = heap.pop()
        let state = node / n
        let x = node % n
        var cur: Int64
        if (state == 0) {
            cur = dist0[x]
        } else {
            cur = dist1[x]
        }
        if (d != cur) {
            continue
        }
        var e = head[x]
        while (e != -1) {
            let y = to[e]
            let ww = w[e]
            if (state == 0) {
                // 普通骑行：(x,0) -> (y,0)，花费 ww
                let nd0 = d + ww
                if (nd0 < dist0[y]) {
                    dist0[y] = nd0
                    heap.push(nd0, y)
                }
                // 蓄力骑行：(x,0) -> (y,1)，花费 2*ww
                let nd1 = d + ww + ww
                if (nd1 < dist1[y]) {
                    dist1[y] = nd1
                    heap.push(nd1, n + y)
                }
            } else {
                // 冲刺骑行：(x,1) -> (y,0)，花费 0
                let nd0 = d
                if (nd0 < dist0[y]) {
                    dist0[y] = nd0
                    heap.push(nd0, y)
                }
            }
            e = nxt[e]
        }
    }

    var ans = dist0[n - 1]
    if (dist1[n - 1] < ans) {
        ans = dist1[n - 1]
    }
    println(ans)
}
