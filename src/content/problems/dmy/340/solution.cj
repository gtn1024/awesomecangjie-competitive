import std.env.*
import std.convert.*

class Dinic {
    var vertexCount: Int64
    var head: Array<Int64>
    var to: Array<Int64>
    var cap: Array<Int64>
    var next: Array<Int64>
    var edgeCount: Int64
    var level: Array<Int64>
    var current: Array<Int64>
    var queue: Array<Int64>

    init(vertexCount: Int64, edgeSlots: Int64) {
        this.vertexCount = vertexCount
        this.head = Array<Int64>(vertexCount, { _ => -1 })
        this.to = Array<Int64>(edgeSlots, { _ => 0 })
        this.cap = Array<Int64>(edgeSlots, { _ => 0 })
        this.next = Array<Int64>(edgeSlots, { _ => -1 })
        this.edgeCount = 0
        this.level = Array<Int64>(vertexCount, { _ => -1 })
        this.current = Array<Int64>(vertexCount, { _ => -1 })
        this.queue = Array<Int64>(vertexCount, { _ => 0 })
    }

    func addEdge(u: Int64, v: Int64, capacity: Int64): Unit {
        this.to[this.edgeCount] = v
        this.cap[this.edgeCount] = capacity
        this.next[this.edgeCount] = this.head[u]
        this.head[u] = this.edgeCount
        this.edgeCount += 1

        this.to[this.edgeCount] = u
        this.cap[this.edgeCount] = 0
        this.next[this.edgeCount] = this.head[v]
        this.head[v] = this.edgeCount
        this.edgeCount += 1
    }

    func bfs(source: Int64, sink: Int64): Bool {
        var i: Int64 = 0
        while (i < this.vertexCount) {
            this.level[i] = -1
            i += 1
        }
        var front: Int64 = 0
        var back: Int64 = 1
        this.queue[0] = source
        this.level[source] = 0
        while (front < back) {
            let u = this.queue[front]
            front += 1
            var e = this.head[u]
            while (e >= 0) {
                let v = this.to[e]
                if (this.cap[e] > 0 && this.level[v] < 0) {
                    this.level[v] = this.level[u] + 1
                    this.queue[back] = v
                    back += 1
                }
                e = this.next[e]
            }
        }
        return this.level[sink] >= 0
    }

    func dfs(u: Int64, sink: Int64, limit: Int64): Int64 {
        if (u == sink) {
            return limit
        }
        var e = this.current[u]
        while (e >= 0) {
            this.current[u] = e
            let v = this.to[e]
            if (this.cap[e] > 0 && this.level[v] == this.level[u] + 1) {
                let available = if (limit < this.cap[e]) { limit } else { this.cap[e] }
                let sent = this.dfs(v, sink, available)
                if (sent > 0) {
                    this.cap[e] -= sent
                    this.cap[e ^ 1] += sent
                    return sent
                }
            }
            e = this.next[e]
            this.current[u] = e
        }
        return 0
    }

    func maxFlow(source: Int64, sink: Int64, infinity: Int64): Int64 {
        var flow: Int64 = 0
        while (this.bfs(source, sink)) {
            var i: Int64 = 0
            while (i < this.vertexCount) {
                this.current[i] = this.head[i]
                i += 1
            }
            while (true) {
                let sent = this.dfs(source, sink, infinity)
                if (sent == 0) {
                    break
                }
                flow += sent
            }
        }
        return flow
    }
}

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = first[0]
    let m = first[1]
    let cellCount = n * m
    let a = Array<Int64>(cellCount, { _ => 0 })
    let b = Array<Int64>(cellCount, { _ => 0 })
    var total: Int64 = 0

    var i: Int64 = 0
    while (i < n) {
        let row = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        var j: Int64 = 0
        while (j < m) {
            let id = i * m + j
            a[id] = row[j]
            total += row[j]
            j += 1
        }
        i += 1
    }
    i = 0
    while (i < n) {
        let row = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        var j: Int64 = 0
        while (j < m) {
            let id = i * m + j
            b[id] = row[j]
            total += row[j]
            j += 1
        }
        i += 1
    }

    let source: Int64 = 0
    let redBase: Int64 = 1
    let whiteBase = redBase + cellCount
    let sink = whiteBase + cellCount
    let dinic = Dinic(sink + 1, 14 * cellCount + 10)
    let infinity = total + 1

    var id: Int64 = 0
    while (id < cellCount) {
        dinic.addEdge(source, redBase + id, a[id])
        dinic.addEdge(whiteBase + id, sink, b[id])
        id += 1
    }

    i = 0
    while (i < n) {
        var j: Int64 = 0
        while (j < m) {
            id = i * m + j
            let red = redBase + id
            dinic.addEdge(red, whiteBase + id, infinity)
            if (i > 0) {
                dinic.addEdge(red, whiteBase + id - m, infinity)
            }
            if (i + 1 < n) {
                dinic.addEdge(red, whiteBase + id + m, infinity)
            }
            if (j > 0) {
                dinic.addEdge(red, whiteBase + id - 1, infinity)
            }
            if (j + 1 < m) {
                dinic.addEdge(red, whiteBase + id + 1, infinity)
            }
            j += 1
        }
        i += 1
    }

    let answer = total - dinic.maxFlow(source, sink, infinity)
    println(answer)
}
