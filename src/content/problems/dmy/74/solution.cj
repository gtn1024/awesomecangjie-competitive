import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let nm = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    let n = nm[0]
    var m = nm[1]
    for (i in 0..n) {
        let rest = n - i - 1
        var x = m
        if (x > 9) {
            x = 9
        }
        var lower = m - 9 * rest
        if (i == 0 && lower < 1) {
            lower = 1
        }
        if (lower > 0 && x < lower) {
            x = lower
        }
        print(x)
        m = m - x
    }
    println()
}
