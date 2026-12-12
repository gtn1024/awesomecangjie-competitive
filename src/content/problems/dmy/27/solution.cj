import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    let cnta = Array<Int64>(10000001, { _ => 0 })
    for (v in a) {
        cnta[v] = cnta[v] + 1
    }
    let cntb = Array<Int64>(n + 1, { _ => 0 })
    for (v in a) {
        cntb[cnta[v]] = cntb[cnta[v]] + 1
    }
    var best: Int64 = 0
    var ans: Int64 = 0
    for (x in 1..(n + 1)) {
        if (cntb[x] >= best) {
            best = cntb[x]
            ans = x
        }
    }
    println(ans)
}
