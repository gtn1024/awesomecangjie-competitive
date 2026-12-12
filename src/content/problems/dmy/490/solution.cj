import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let nn = n
    var best = Array<Int64>(nn + 1, { _ => 0 })
    var total: Int64 = 0
    for (_ in 0..n) {
        let line = reader.readln().getOrThrow().split(" ", removeEmpty: true)
        let c = Int64.parse(line[0])
        let w = Int64.parse(line[1])
        if (w > best[c]) {
            total += w - best[c]
            best[c] = w
        }
    }
    println(total)
}
