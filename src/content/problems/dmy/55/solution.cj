import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let line = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    let a = line[0]
    let b = line[1]
    let c = line[2]
    let d = line[3]
    let l = a * d
    let r = b * c
    if (l > r) {
        println(">")
    } else if (l < r) {
        println("<")
    } else {
        println("=")
    }
}
