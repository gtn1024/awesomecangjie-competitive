import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    for (i in 0..n) {
        for (j in 0..(n - 1 - i)) {
            print(" ")
        }
        for (j in 0..(2 * i + 1)) {
            print("#")
        }
        println()
    }
    for (i in 0..n) {
        for (j in 0..(n - 1)) {
            print(" ")
        }
        println("#")
    }
}
