import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    var xs = Array<Int64>(n, { _ => 0 })
    var ys = Array<Int64>(n, { _ => 0 })
    for (i in 0..n) {
        let p = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ q => Int64.parse(q) })
        xs[i] = p[0]
        ys[i] = p[1]
    }
    var first = true
    for (i in 0..n) {
        var best: Int64 = 1 << 62
        var bestj: Int64 = -1
        for (j in 0..n) {
            if (j == i) {
                continue
            }
            let dx = xs[i] - xs[j]
            let dy = ys[i] - ys[j]
            let d = dx * dx + dy * dy
            if (d < best) {
                best = d
                bestj = j
            }
        }
        if (!first) {
            print(" ")
        }
        print(bestj + 1)
        first = false
    }
    println()
}
