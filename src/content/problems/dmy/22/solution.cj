import std.convert.*
import std.env.*
import std.sort.*

func solve() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let nn = n
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    let order = Array<Int64>(nn, { i => i })
    sort(order, key: { i => a[i] })
    let pos = Array<Int64>(nn, { _ => 0 })
    let wait = Array<Int64>(nn, { _ => 0 })
    var pre: Int64 = 0
    for (j in 0..nn) {
        pos[order[j]] = j
        wait[j] = pre
        pre += a[order[j]]
    }
    var total: Int64 = 0
    for (j in 0..nn) {
        total += wait[j]
    }
    for (i in 0..nn) {
        let j = pos[i]
        println(total - wait[j] - a[i] * (n - 1 - j))
    }
}

main() {
    solve()
}
