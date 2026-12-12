import std.env.*

main() {
    let reader = getStdIn()
    let s = reader.readln().getOrThrow()
    var d = 0
    var m = 0
    var y = 0
    for (ch in s) {
        if (ch == 100) {        // 'd'
            d += 1
        } else if (ch == 109) { // 'm'
            m += 1
        } else if (ch == 121) { // 'y'
            y += 1
        }
    }
    println("${d} ${m} ${y}")
}
