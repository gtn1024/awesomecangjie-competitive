import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let m = a[1]
    var x = a[2]
    let s = reader.readln().getOrThrow()
    for (ch in s.toRuneArray()) {
        if (ch == r'L') {
            if (x > 0) {
                x -= 1
            }
        } else if (x < m) {
            x += 1
        }
    }
    println(x)
}
