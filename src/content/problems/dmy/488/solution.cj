import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let input = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let a = input[0]
    let b = input[1]
    let k = input[2]
    let forward = 10 * a + b
    let backward = 10 * b + a
    if ((forward % k == 0) != (backward % k == 0)) {
        println("Yes")
    } else {
        println("No")
    }
}
