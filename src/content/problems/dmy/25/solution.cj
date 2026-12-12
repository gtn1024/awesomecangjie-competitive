import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    for (_ in 0..n) {
        print("#")
    }
    println()
    for (_ in 0..(n - 2)) {
        print("#")
        for (_ in 0..(n - 2)) {
            print(" ")
        }
        println("#")
    }
    for (_ in 0..n) {
        print("#")
    }
    println()
}
