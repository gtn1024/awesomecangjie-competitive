import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let v = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    if ((v[0] % 2 == 1) && (v[1] % 2 == 1)) {
        println("Yes")
    } else {
        println("No")
    }
}
