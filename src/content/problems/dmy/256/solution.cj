import std.env.*

main() {
    let reader = getStdIn()
    let s = reader.readln().getOrThrow().toRuneArray()
    let x = UInt32(s[0])
    let y = UInt32(s[2])
    var ok = false
    if (s[1] == r'<') {
        ok = x < y
    } else if (s[1] == r'=') {
        ok = x == y
    } else {
        ok = x > y
    }
    if (ok) {
        println("Yes")
    } else {
        println("No")
    }
}
