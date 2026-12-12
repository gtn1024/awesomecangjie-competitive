import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let k = Int64.parse(reader.readln().getOrThrow())
    let s = reader.readln().getOrThrow()
    if (Int64(s.size) > k) {
        println("Yes")
    } else {
        println("No")
    }
}
