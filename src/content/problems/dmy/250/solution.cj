import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let values = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = values[0]
    let x = values[1]
    let y = values[2]
    let k = values[3]

    let answer = (y - 1 + k - x) % n + 1
    println(answer)
}
