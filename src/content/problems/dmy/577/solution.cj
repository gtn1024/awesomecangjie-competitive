import std.env.*
import std.convert.*
import std.sort.*
import std.collection.*

var parent = HashMap<Int64, Int64>()

func find(x: Int64): Int64 {
    var r = x
    while (parent.contains(r)) {
        r = parent[r]
    }
    var c = x
    while (parent.contains(c)) {
        let nxt = parent[c]
        parent[c] = r
        c = nxt
    }
    return r
}

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let k = first[1]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    var total: Int64 = 0
    for (x in a) {
        total += x
    }
    sort(a, descending: true)
    var saved: Int64 = 0
    for (x in a) {
        let d = x / k
        let s = find(d)
        if (s >= 0) {
            saved += x
            parent[s] = s - 1
        }
    }
    println(total - saved)
}
