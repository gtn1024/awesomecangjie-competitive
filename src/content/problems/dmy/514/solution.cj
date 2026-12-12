import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = first[0]
    let k = first[1]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let c = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let nn = n
    let w = Array<Int64>(nn + 2, { _ => 0 })
    var total: Int64 = 0
    for (i in 0..nn) {
        w[a[i]] += c[i]
        total += c[i]
    }
    let pre = Array<Int64>(nn + 2, { _ => 0 })
    for (i in 1..=nn) {
        pre[i] = pre[i - 1] + w[i]
    }
    var best: Int64 = 0
    for (x in 1..=nn) {
        var r = x + k
        if (r > nn) {
            r = nn
        }
        let s = pre[r] - pre[x - 1]
        if (s > best) {
            best = s
        }
    }
    println(total - best)
}
