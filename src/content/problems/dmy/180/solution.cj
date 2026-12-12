import std.env.*

main() {
    let reader = getStdIn()
    let s = reader.readln().getOrThrow()
    var x: Int64 = 0
    var y: Int64 = 0
    for (b in s) {
        if (b == 85u8) {       // 'U'
            y += 1
        } else if (b == 68u8) { // 'D'
            y -= 1
        } else if (b == 76u8) { // 'L'
            x -= 1
        } else if (b == 82u8) { // 'R'
            x += 1
        }
    }
    println("${x} ${y}")
}
