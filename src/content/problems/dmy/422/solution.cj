import std.env.*

main() {
    let reader = getStdIn()
    let s = reader.readln().getOrThrow().toRuneArray()
    var i: Int64 = 2
    while (s[i] != r']') {
        print(s[i])
        i++
    }
    println()
}
