import std.env.*
import std.convert.*
import std.collection.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let nn = n + 1
    let g = Array<ArrayList<Int64>>(nn, { _ => ArrayList<Int64>() })
    var i: Int64 = 1
    while (i < n) {
        let parts = reader.readln().getOrThrow().split(" ", removeEmpty: true)
        let u = Int64.parse(parts[0])
        let v = Int64.parse(parts[1])
        g[u].add(v)
        g[v].add(u)
        i += 1
    }

    let parent = Array<Int64>(nn, { _ => 0 })
    let sz = Array<Int64>(nn, { _ => 1 })
    let order = ArrayList<Int64>()
    order.add(1)
    var head: Int64 = 0
    while (head < order.size) {
        let v = order[head]
        for (w in g[v]) {
            if (w != parent[v]) {
                parent[w] = v
                order.add(w)
            }
        }
        head += 1
    }

    let down = Array<Int64>(nn, { _ => 0 })
    let up = Array<Int64>(nn, { _ => 0 })

    var pos = order.size - 1
    while (pos >= 0) {
        let v = order[pos]
        var evenCount: Int64 = 0
        var sum: Int64 = 0
        var evenSum: Int64 = 0
        for (w in g[v]) {
            if (parent[w] == v) {
                sz[v] += sz[w]
                sum += down[w]
                if (sz[w] % 2 == 0) {
                    evenCount += 1
                    evenSum += down[w]
                }
            }
        }
        if (evenCount == 0) {
            down[v] = 1 + sum
        } else if (evenCount == 1) {
            down[v] = evenSum
        } else {
            down[v] = 0
        }
        pos -= 1
    }

    var ordered: Int64 = 0
    var singleton: Int64 = 0
    for (v in order) {
        var evenCount: Int64 = 0
        var sum: Int64 = 0
        var evenSum: Int64 = 0
        for (w in g[v]) {
            var branchSize: Int64 = 0
            var incoming: Int64 = 0
            if (parent[w] == v) {
                branchSize = sz[w]
                incoming = down[w]
            } else {
                branchSize = n - sz[v]
                incoming = up[v]
            }
            sum += incoming
            if (branchSize % 2 == 0) {
                evenCount += 1
                evenSum += incoming
            }
        }
        if (evenCount == 0) {
            ordered += 1 + sum
            singleton += 1
        } else if (evenCount == 1) {
            ordered += evenSum
        }
        for (w in g[v]) {
            if (parent[w] == v) {
                let isEven = sz[w] % 2 == 0
                var remainingEven = evenCount
                if (isEven) {
                    remainingEven -= 1
                }
                if (remainingEven == 0) {
                    up[w] = 1 + sum - down[w]
                } else if (remainingEven == 1) {
                    var sub: Int64 = 0
                    if (isEven) {
                        sub = down[w]
                    }
                    up[w] = evenSum - sub
                } else {
                    up[w] = 0
                }
            }
        }
    }
    println((ordered + singleton) / 2)
}
