import std.env.*
import std.convert.*
import std.collection.*

func addEdge(edges: Array<ArrayList<Int64>>, indeg: Array<Int64>, a: Int64, b: Int64) {
    edges[a].add(b)
    indeg[b] += 1
}

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let m = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ s: String => Int64.parse(s) })
    let size = n + 1
    let edges = Array<ArrayList<Int64>>(size, { _ => ArrayList<Int64>() })
    let indeg = Array<Int64>(size, { _ => 0 })
    var increasing = m[0] != 1
    if (increasing) {
        addEdge(edges, indeg, 1, 2)
    } else {
        addEdge(edges, indeg, 2, 1)
    }
    for (i in 1..=n - 2) {
        let x = i
        let y = i + 1
        let z = i + 2
        let middle = m[i - 1] - i
        if (middle == 2) {
            if (increasing) {
                addEdge(edges, indeg, x, z)
                addEdge(edges, indeg, z, y)
            } else {
                addEdge(edges, indeg, y, z)
                addEdge(edges, indeg, z, x)
            }
        } else {
            let newIsLarger = (middle == 1) == increasing
            if (newIsLarger) {
                addEdge(edges, indeg, x, z)
                addEdge(edges, indeg, y, z)
            } else {
                addEdge(edges, indeg, z, x)
                addEdge(edges, indeg, z, y)
            }
        }
        if (middle != 1) {
            increasing = !increasing
        }
    }
    let ans = Array<Int64>(size, { _ => 0 })
    let queue = Array<Int64>(size, { _ => 0 })
    var head = 0
    var tail = 0
    for (i in 1..=n) {
        if (indeg[i] == 0) {
            queue[tail] = i
            tail += 1
        }
    }
    while (head < tail) {
        let v = queue[head]
        ans[v] = head + 1
        for (u in edges[v]) {
            indeg[u] -= 1
            if (indeg[u] == 0) {
                queue[tail] = u
                tail += 1
            }
        }
        head += 1
    }
    for (i in 1..=n) {
        if (i > 1) {
            print(" ")
        }
        print(ans[i])
    }
    println()
}
