import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    var ans = "Topic Training"
    if (n % 4 == 2) {
        ans = "Contest"
    } else if (n % 4 == 0) {
        ans = "Summary Meeting"
    }
    println(ans)
}
