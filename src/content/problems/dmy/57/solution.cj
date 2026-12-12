import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    for (x in 0..n) {
        for (y in 0..n) {
            var d = x
            if (y < d) {
                d = y
            }
            if (n - 1 - x < d) {
                d = n - 1 - x
            }
            if (n - 1 - y < d) {
                d = n - 1 - y
            }
            if (d % 2 == 0) {
                print("#")
            } else {
                print(" ")
            }
        }
        println()
    }
}
