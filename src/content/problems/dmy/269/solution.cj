import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let x = Int64.parse(reader.readln().getOrThrow())
    let shift = ((x - 2026) % 7 + 7) % 7
    var day = 2 - shift
    if (day <= 0) {
        day += 7
    }
    println("1 ${day}")
}
