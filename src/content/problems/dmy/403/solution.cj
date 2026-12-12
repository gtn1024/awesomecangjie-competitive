import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    println("${(n - 1) / 30 + 1} ${(n - 1) % 30 + 1}")
}
