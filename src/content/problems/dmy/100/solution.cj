import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    var maxS: Int64 = 0
    var minS: Int64 = 0
    for (i in 0..n) {
        let v = a[i]
        let nmax = if (maxS > v - minS) { maxS } else { v - minS }
        let nmin = if (minS < v - maxS) { minS } else { v - maxS }
        maxS = nmax
        minS = nmin
    }
    println((2 * maxS).toString())
}
