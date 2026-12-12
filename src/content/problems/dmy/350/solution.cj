import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let nn = n
    let a = Array<Array<Int64>>(nn, { _ => Array<Int64>(nn, { _ => 0 }) })
    var cnt: Int64 = 1
    for (k in 0..(2 * nn - 1)) {
        var i: Int64 = 0
        var j: Int64 = k
        if (k >= nn) {
            i = k - nn + 1
            j = nn - 1
        }
        while (i < nn && j >= 0) {
            a[i][j] = cnt
            cnt += 1
            i += 1
            j -= 1
        }
    }
    for (i in 0..nn) {
        for (j in 0..nn) {
            if (j != 0) {
                print(" ")
            }
            print(a[i][j])
        }
        println()
    }
}
