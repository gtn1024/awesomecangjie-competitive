import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    var s = "Winter"
    if (3 <= n && n <= 5) {
        s = "Spring"
    } else if (6 <= n && n <= 8) {
        s = "Summer"
    } else if (9 <= n && n <= 11) {
        s = "Autumn"
    }
    println(s)
}
