import std.convert.*
import std.env.*
import std.sort.*

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = first[0]
    var remaining = first[1]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let b = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let c = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    var answer: Int64 = 0
    let gain = Array<Int64>(n, { _ => 0 })
    var prefix: Int64 = 0
    for (i in 0..n) {
        answer += a[i] * b[i]
        prefix += b[i]
        gain[i] = if (prefix >= 0) { prefix } else { -prefix }
    }

    let order = Array<Int64>(n, { i => i })
    sort(order, key: { i: Int64 => gain[i] }, descending: true)
    for (i in order) {
        if (remaining == 0) {
            break
        }
        let take = if (c[i] < remaining) { c[i] } else { remaining }
        answer += take * gain[i]
        remaining -= take
    }
    println(answer)
}
