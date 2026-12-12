import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let x = a[0]
    let y = a[1]
    let op = a[2]
    let ans = if (op == 1) {
        if (x > y) { x } else { y }
    } else {
        if (x < y) { x } else { y }
    }
    println(ans)
}
