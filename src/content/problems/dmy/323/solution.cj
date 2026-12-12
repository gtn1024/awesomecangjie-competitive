import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let s = reader.readln().getOrThrow()
    for (ch in s.runes()) {
        if (ch == r'b') {
            print(r'd')
        } else if (ch == r'd') {
            print(r'b')
        } else if (ch == r'p') {
            print(r'q')
        } else if (ch == r'q') {
            print(r'p')
        } else {
            print(ch)
        }
    }
    println()
}
