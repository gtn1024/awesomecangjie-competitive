import std.env.*

main() {
    let reader = getStdIn()
    reader.readln().getOrThrow()
    let s = reader.readln().getOrThrow()
    var found = false
    for (ch in s.runes()) {
        if (ch == r'D' || ch == r'M' || ch == r'Y') {
            print(ch)
            found = true
        }
    }
    if (found) {
        println()
    } else {
        println(-1)
    }
}
