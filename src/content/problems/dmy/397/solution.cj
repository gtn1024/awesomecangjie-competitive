import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    print("1")
    for (i in 0..n) {
        print("0")
    }
    println()
}
