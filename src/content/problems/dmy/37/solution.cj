import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let line = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    let l = line[0]
    let r = line[1]
    let k = line[2]
    println(r / k - (l - 1) / k)
}
